#!/usr/bin/env node
/**
 * رفع وسائط من قرص السيرفر إلى Firebase Storage عبر تدفّق (Streaming) — بدون Zip/Tar.
 *
 * التشغيل على السيرفر (Linux) حيث يوجد المجلد المصدر، مثلاً:
 *   cd /path/to/juhacarapp/tools/firebase-migrate
 *   export GOOGLE_APPLICATION_CREDENTIALS=/secure/path/serviceAccount.json
 *   node stream-upload-storage.mjs
 *   node stream-upload-storage.mjs --dry-run
 *   node stream-upload-storage.mjs --concurrency 2
 *
 * الهدف: الحفاظ على المسار النسبي تحت مجلد uploads حتى تطابق أسماء الملفات/المسارات
 * المخزنة في Firestore (ListMedia، UserImg، …) مع بادئة قابلة للضبط.
 */

import 'dotenv/config';
import { readFileSync, existsSync, createReadStream } from 'fs';
import { readdir } from 'fs/promises';
import path from 'path';
import { fileURLToPath } from 'url';
import { pipeline } from 'stream/promises';
import admin from 'firebase-admin';

const __dirname = path.dirname(fileURLToPath(import.meta.url));

const SOURCE_DIR =
  process.env.UPLOADS_SOURCE_DIR || '/home/juhacar/be/uploads';
const OBJECT_PREFIX = (process.env.STORAGE_OBJECT_PREFIX || 'uploads')
  .replace(/\/$/, '')
  .replace(/^\//, '');
const BUCKET_NAME = (process.env.FIREBASE_STORAGE_BUCKET || '').trim();
const CONCURRENCY = Math.max(
  1,
  Math.min(8, parseInt(process.env.UPLOAD_CONCURRENCY || '2', 10)),
);
const SKIP_EXISTING = process.env.STORAGE_SKIP_IF_SAME_SIZE !== '0';
const EXPECT_PROJECT = (process.env.FIREBASE_PROJECT_ID || '').trim();

const CT = {
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.png': 'image/png',
  '.webp': 'image/webp',
  '.gif': 'image/gif',
  '.mp4': 'video/mp4',
  '.webm': 'video/webm',
  '.mov': 'video/quicktime',
  '.pdf': 'application/pdf',
  '.svg': 'image/svg+xml',
  '.json': 'application/json',
};

function guessContentType(filePath) {
  const e = path.extname(filePath).toLowerCase();
  return CT[e] || 'application/octet-stream';
}

function assertProject(json) {
  const pid = json.project_id;
  if (EXPECT_PROJECT && pid !== EXPECT_PROJECT) {
    throw new Error(
      `مفتاح الخدمة لمشروع "${pid}" وليس "${EXPECT_PROJECT}".`,
    );
  }
  if (pid) console.log(`Firebase project_id: ${pid}`);
}

function initAdmin() {
  const saPath = process.env.GOOGLE_APPLICATION_CREDENTIALS;
  if (saPath) {
    const resolved = path.isAbsolute(saPath)
      ? saPath
      : path.join(__dirname, saPath);
    if (existsSync(resolved)) {
      const json = JSON.parse(readFileSync(resolved, 'utf8'));
      assertProject(json);
      const bucketOpt =
        BUCKET_NAME ||
        `${json.project_id}.firebasestorage.app` ||
        `${json.project_id}.appspot.com`;
      admin.initializeApp({
        credential: admin.credential.cert(json),
        storageBucket: bucketOpt,
      });
      console.log('Firebase Admin: initialized (service account)');
      return;
    }
  }
  admin.initializeApp(
    BUCKET_NAME ? { storageBucket: BUCKET_NAME } : undefined,
  );
  console.log('Firebase Admin: default credentials');
}

function getBucket() {
  const storage = admin.storage();
  if (BUCKET_NAME) return storage.bucket(BUCKET_NAME);
  return storage.bucket();
}

/** جمع كل الملفات تحت الجذر مع المسار النسبي بشرطات / */
async function collectFiles(rootDir, base = rootDir, out = []) {
  const entries = await readdir(rootDir, { withFileTypes: true });
  for (const ent of entries) {
    const full = path.join(rootDir, ent.name);
    if (ent.isDirectory()) {
      await collectFiles(full, base, out);
    } else if (ent.isFile()) {
      if (ent.name.startsWith('.')) continue;
      const rel = path.relative(base, full).split(path.sep).join('/');
      out.push({ full, rel });
    }
  }
  return out;
}

async function remoteSizeMatches(bucket, dest, localFull) {
  if (!SKIP_EXISTING) return false;
  try {
    const [meta] = await bucket.file(dest).getMetadata();
    const { statSync } = await import('fs');
    const st = statSync(localFull);
    return parseInt(String(meta.size), 10) === st.size;
  } catch {
    return false;
  }
}

async function uploadOne(bucket, localFull, relKey, dryRun) {
  const dest = `${OBJECT_PREFIX}/${relKey}`.replace(/\/+/g, '/');
  if (dryRun) {
    console.log(`[dry-run] ${localFull} → gs://${bucket.name}/${dest}`);
    return { skipped: false, dry: true };
  }
  if (await remoteSizeMatches(bucket, dest, localFull)) {
    return { skipped: true };
  }
  const file = bucket.file(dest);
  const read = createReadStream(localFull);
  const write = file.createWriteStream({
    resumable: true,
    metadata: { contentType: guessContentType(localFull) },
  });
  await pipeline(read, write);
  return { skipped: false };
}

async function runPool(items, concurrency, fn) {
  let i = 0;
  let active = 0;
  return new Promise((resolve, reject) => {
    const next = () => {
      if (i >= items.length && active === 0) return resolve();
      while (active < concurrency && i < items.length) {
        const item = items[i++];
        active++;
        fn(item)
          .catch(reject)
          .finally(() => {
            active--;
            next();
          });
      }
    };
    next();
  });
}

function parseCli() {
  const argv = process.argv.slice(2);
  return {
    dryRun: argv.includes('--dry-run'),
    concurrency: (() => {
      const i = argv.findIndex((a) => a === '--concurrency');
      if (i >= 0 && argv[i + 1])
        return Math.max(1, Math.min(8, parseInt(argv[i + 1], 10) || 2));
      return CONCURRENCY;
    })(),
  };
}

async function main() {
  const { dryRun, concurrency } = parseCli();
  console.log('— إعدادات الرفع —');
  console.log('  SOURCE_DIR     :', SOURCE_DIR);
  console.log('  OBJECT_PREFIX  :', OBJECT_PREFIX);
  console.log('  concurrency    :', concurrency);
  console.log('  dry-run        :', dryRun);
  console.log('  skip same size :', SKIP_EXISTING);

  if (!existsSync(SOURCE_DIR)) {
    console.error('المجلد المصدر غير موجود:', SOURCE_DIR);
    process.exit(1);
  }

  initAdmin();
  const bucket = getBucket();
  console.log('  bucket         :', bucket.name);

  console.log('\nجارٍ فهرسة الملفات…');
  const files = await collectFiles(SOURCE_DIR);
  console.log('عدد الملفات:', files.length);

  let done = 0;
  let skipped = 0;
  let errors = 0;
  const t0 = Date.now();

  const tasks = files.map((f) => async () => {
    try {
      const r = await uploadOne(bucket, f.full, f.rel, dryRun);
      if (r.skipped) skipped++;
      done++;
      if (done % 500 === 0 || done === files.length) {
        const sec = ((Date.now() - t0) / 1000).toFixed(1);
        console.log(`تقدم: ${done}/${files.length} (تخطي=${skipped}) — ${sec}s`);
      }
    } catch (e) {
      errors++;
      console.error('فشل:', f.rel, e.message || e);
    }
  });

  await runPool(tasks, concurrency, (task) => task());

  console.log('\n— انتهى —');
  console.log(
    `  عُالج بنجاح: ${done} (منها تخطي لوجود نفس الحجم: ${skipped})  أخطاء: ${errors}  إجمالي الملفات: ${files.length}`,
  );
  if (errors) process.exit(1);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
