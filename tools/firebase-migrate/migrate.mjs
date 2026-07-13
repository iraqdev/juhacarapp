#!/usr/bin/env node
/**
 * ترحيل من باك إند juhacar إلى Firebase (Firestore + اختياري Auth).
 *
 * استخدام:
 *   npm install
 *   copy env.example .env   ثم عبّئ ADMIN_X_AUTH_TOKEN و GOOGLE_APPLICATION_CREDENTIALS
 *
 *   node migrate.mjs userapp
 *   node migrate.mjs userapp --auth
 *   node migrate.mjs firestore CoreMainModel
 *   node migrate.mjs firestore CoreMainModel --sort '"DateCreated" ASC'
 *   node migrate.mjs firestore StoresModel --limit 10 --timeout 120000 --sort '"DateCreated" ASC'
 *   (اختياري: --fs-batch=10  --pause-ms=500  لتخفيف الضغط على السيرفر/Firestore)
 *
 * ملاحظات:
 * - كلمات المرور لا تُنسخ إلى Firestore (تُزال من الوثيقة).
 * - --auth ينشئ مستخدم Auth بـ uid = id الباك إند إن وُجد بريد صالح؛ ويُنشئ كلمة مرور مؤقتة (المستخدم يحتاج إعادة تعيين).
 * - ملفات uploads/ على السيرفر القديم لا تُرفع تلقائيًا إلى Storage هنا؛ يمكن إضافة خطوة لاحقة.
 *
 * مشروع الهدف الافتراضي للترحيل: juha (Project ID: juha-456e1).
 *
 * الباك إند: الأداة ترسل فقط طلبات قراءة (POST لجلب وثائق) ولا تستدعي حذفاً أو تعديلاً على السيرفر.
 */

import 'dotenv/config';
import { readFileSync, existsSync } from 'fs';
import { fileURLToPath } from 'url';
import path from 'path';
import crypto from 'crypto';
import admin from 'firebase-admin';

const __dirname = path.dirname(fileURLToPath(import.meta.url));

const API = (process.env.BACKEND_API_URL || 'https://juhacar.com/be').replace(/\/$/, '');
const TOKEN = process.env.ADMIN_X_AUTH_TOKEN || '';
const PAGE_LIMIT = Math.min(500, Math.max(1, parseInt(process.env.PAGE_LIMIT || '100', 10)));
const USER_COLLECTION_FS = process.env.FIRESTORE_USER_COLLECTION || 'UserApp';
const PREFIX = (process.env.FIRESTORE_PREFIX || '').replace(/\/$/, '');
const EXPECT_PROJECT = (process.env.FIREBASE_PROJECT_ID || '').trim();

function firestorePath(collectionName) {
  const c = PREFIX ? `${PREFIX}_${collectionName}` : collectionName;
  return c;
}

function assertProjectMatchesServiceAccount(json) {
  const pid = json.project_id;
  if (EXPECT_PROJECT && pid !== EXPECT_PROJECT) {
    throw new Error(
      `ملف المفتاح لمشروع "${pid}" بينما FIREBASE_PROJECT_ID="${EXPECT_PROJECT}". استخدم مفتاحًا من مشروع juha-456e1.`,
    );
  }
  if (pid) console.log(`Firebase project_id: ${pid}`);
}

function initFirebase() {
  const saPath = process.env.GOOGLE_APPLICATION_CREDENTIALS;
  if (saPath && existsSync(path.isAbsolute(saPath) ? saPath : path.join(__dirname, saPath))) {
    const resolved = path.isAbsolute(saPath) ? saPath : path.join(__dirname, saPath);
    const json = JSON.parse(readFileSync(resolved, 'utf8'));
    assertProjectMatchesServiceAccount(json);
    admin.initializeApp({ credential: admin.credential.cert(json) });
    console.log('Firebase: initialized from service account file');
    return;
  }
  if (saPath && existsSync(saPath)) {
    const json = JSON.parse(readFileSync(saPath, 'utf8'));
    assertProjectMatchesServiceAccount(json);
    admin.initializeApp({ credential: admin.credential.cert(json) });
    console.log('Firebase: initialized from GOOGLE_APPLICATION_CREDENTIALS path');
    return;
  }
  admin.initializeApp();
  console.log('Firebase: default credentials (ADC)');
  if (EXPECT_PROJECT) {
    console.warn('تحذير: لا يمكن التحقق من FIREBASE_PROJECT_ID بدون ملف serviceAccount JSON.');
  }
}

async function postJson(urlPath, body) {
  if (!TOKEN) {
    throw new Error('ADMIN_X_AUTH_TOKEN مفقود في .env');
  }
  const url = `${API}${urlPath.startsWith('/') ? '' : '/'}${urlPath}`;
  const res = await fetch(url, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
      'x-auth-token': TOKEN,
    },
    body: JSON.stringify(body),
  });
  const text = await res.text();
  let data;
  try {
    data = text ? JSON.parse(text) : null;
  } catch {
    throw new Error(`استجابة غير JSON من ${url}: ${text.slice(0, 200)}`);
  }
  if (!res.ok) {
    throw new Error(`HTTP ${res.status} ${url}: ${text.slice(0, 500)}`);
  }
  return data;
}

function stripSensitive(doc) {
  const o = { ...doc };
  delete o.password;
  delete o.Password;
  return o;
}

function withMeta(doc) {
  return {
    ...doc,
    _migratedAt: admin.firestore.FieldValue.serverTimestamp(),
    _sourceBackend: API,
  };
}

function tempPassword() {
  return crypto.randomBytes(16).toString('base64url') + 'Aa1!';
}

function docId(raw) {
  if (raw == null) return null;
  const v = raw.id ?? raw._id;
  return v != null ? String(v) : null;
}

async function createAuthUser(doc) {
  const uid = docId(doc);
  if (!uid) return { skipped: true, reason: 'no id' };

  const email = (doc.EmailUser || doc.email || '').trim();
  if (!email || !email.includes('@')) {
    return { skipped: true, reason: 'no valid email' };
  }

  try {
    await admin.auth().createUser({
      uid,
      email,
      emailVerified: false,
      password: tempPassword(),
      displayName: (doc.NameUser || doc.name || '').trim() || undefined,
    });
    return { created: true, uid };
  } catch (e) {
    if (e.code === 'auth/uid-already-exists' || e.code === 'auth/email-already-exists') {
      return { skipped: true, reason: e.code };
    }
    throw e;
  }
}

async function writeBatchFirestore(db, collectionName, docs, maxOpsPerCommit = 450) {
  const cap = Math.min(500, Math.max(1, maxOpsPerCommit));
  const col = firestorePath(collectionName);
  let batch = db.batch();
  let n = 0;
  let written = 0;

  for (const raw of docs) {
    const id = docId(raw);
    if (!id) {
      console.warn('تخطي وثيقة بدون id:', JSON.stringify(raw).slice(0, 120));
      continue;
    }
    const ref = db.collection(col).doc(id);
    batch.set(ref, withMeta(stripSensitive(raw)), { merge: true });
    n++;
    written++;
    if (n >= cap) {
      await batch.commit();
      batch = db.batch();
      n = 0;
    }
  }
  if (n > 0) await batch.commit();
  return written;
}

function sleep(ms) {
  return new Promise((r) => setTimeout(r, ms));
}

/** محاولة تمديد مهلة gRPC لـ Firestore (إن دعمها الإصدار) */
function applyFirestoreTimeoutMs(timeoutMs) {
  if (!timeoutMs || timeoutMs < 1000) return;
  const sec = Math.min(3600, Math.max(10, Math.ceil(timeoutMs / 1000)));
  try {
    admin.firestore().settings({ timeoutSeconds: sec });
    console.log(`Firestore: timeoutSeconds ≈ ${sec}`);
  } catch (e) {
    console.warn('Firestore: تعذر ضبط timeoutSeconds — نعتمد على دفعات أصغر فقط.', e.message);
  }
}

/**
 * جلب UserApp عبر /generic/get-anydocsdyninit (مثل التطبيق) — لا يشترط دور admin.
 * يبقي الباك إند دون تعديل؛ يقرأ فقط.
 */
async function fetchUserAppPage(pageIndex, limit, sortStr) {
  return fetchGenericPage('UserApp', pageIndex, limit, sortStr, '');
}

/** مطابق لـ BaseServiceFutureListDynSerch.find → get-anydocsdyninit */
async function fetchGenericPage(collection, pageIndex, limit, sortStr, searchText = '') {
  const body = {
    collection,
    page: pageIndex * limit,
    limit,
    sort: sortStr,
    searchText,
    searchExpr: [],
  };
  const data = await postJson('/generic/get-anydocsdyninit', body);
  const resDocs = Array.isArray(data.resDocs) ? data.resDocs : [];
  const countRaw = data.resCountDocs ?? '0';
  const total = parseInt(String(countRaw), 10) || 0;
  return { docs: resDocs, total };
}

async function migrateUserapp(withAuth) {
  initFirebase();
  const db = admin.firestore();
  const sortStr = '"EmailUser" ASC';
  let page = 0;
  let totalImported = 0;
  let authOk = 0;
  let authSkip = 0;

  const first = await fetchUserAppPage(0, PAGE_LIMIT, sortStr);
  const total = first.total;
  console.log(`UserApp: العدد المُعلَن من الباك إند ≈ ${total}`);

  let batch = first.docs;
  while (batch.length > 0) {
    console.log(`UserApp: صفحة ${page} — ${batch.length} وثيقة`);
    const written = await writeBatchFirestore(db, USER_COLLECTION_FS, batch);
    totalImported += written;

    if (withAuth) {
      for (const doc of batch) {
        const r = await createAuthUser(doc);
        if (r.created) authOk++;
        else if (r.skipped) authSkip++;
      }
    }

    if (batch.length < PAGE_LIMIT) break;
    page += 1;
    const next = await fetchUserAppPage(page, PAGE_LIMIT, sortStr);
    batch = next.docs;
  }

  console.log(`تم: Firestore ${USER_COLLECTION_FS} → ${totalImported} وثيقة`);
  if (withAuth) console.log(`Auth: مُنشأ ${authOk}، متروك/موجود ${authSkip}`);
}

async function migrateFirestoreCollection(collectionName, sortStr, opts = {}) {
  const pageLimit = Math.min(500, Math.max(1, opts.pageLimit ?? PAGE_LIMIT));
  const fsBatchMax =
    opts.fsBatchMax != null
      ? Math.min(500, Math.max(1, opts.fsBatchMax))
      : pageLimit <= 25
        ? Math.max(1, pageLimit)
        : 450;
  const pauseMs = Math.max(0, opts.pauseMs ?? 0);

  initFirebase();
  if (opts.timeoutMs) applyFirestoreTimeoutMs(opts.timeoutMs);
  const db = admin.firestore();

  let page = 0;
  let totalImported = 0;

  const first = await fetchGenericPage(collectionName, 0, pageLimit, sortStr);
  console.log(
    `${collectionName}: العدد المُعلَن ≈ ${first.total} (pageLimit=${pageLimit}, fsBatch=${fsBatchMax})`,
  );

  let batch = first.docs;
  while (batch.length > 0) {
    console.log(`${collectionName}: صفحة ${page} — ${batch.length} وثيقة`);
    totalImported += await writeBatchFirestore(db, collectionName, batch, fsBatchMax);
    if (batch.length < pageLimit) break;
    page += 1;
    if (pauseMs) await sleep(pauseMs);
    const next = await fetchGenericPage(collectionName, page, pageLimit, sortStr);
    batch = next.docs;
  }

  console.log(`تم: Firestore ${firestorePath(collectionName)} → ${totalImported} وثيقة`);
}

/** ترتيب الترحيل (قراءة فقط من API) — حقول sort من نماذج Flutter / PostgreSQL */
const BATCH_PRIORITY = [
  { collection: 'StoresModel', sort: '"DateCreated" ASC' },
  { collection: 'CoreMainModel', sort: '"DateCreated" ASC' },
  { collection: 'CoreDetailesModel', sort: '"Index" ASC' },
  { collection: 'CoreMediaTable', sort: '"DateUpload" ASC' },
  { collection: 'ConversationsModel', sort: '"DateCreated" ASC' },
  { collection: 'ConvMessageModel', sort: '"msg_timestampe" ASC' },
  { collection: 'SettingDepartmentModel', sort: '"Index" ASC' },
  { collection: 'SettingCategoriesModel', sort: '"Index" ASC' },
  { collection: 'SettingOperationModel', sort: '"Index" ASC' },
  { collection: 'BannerItemModel', sort: '"Index" ASC' },
  { collection: 'BubbleItemModel', sort: '"Index" ASC' },
  { collection: 'NotificationModel', sort: '"created_at" ASC' },
  { collection: 'CoreReactUserModel', sort: '"Index" ASC' },
];

async function migrateBatch() {
  initFirebase();
  const db = admin.firestore();
  const summary = [];

  for (const { collection, sort } of BATCH_PRIORITY) {
    console.log(`\n========== بدء: ${collection} ==========`);
    try {
      let page = 0;
      let totalImported = 0;
      const first = await fetchGenericPage(collection, 0, PAGE_LIMIT, sort);
      console.log(`${collection}: العدد المُعلَن ≈ ${first.total}`);
      let batch = first.docs;
      while (batch.length > 0) {
        console.log(`${collection}: صفحة ${page} — ${batch.length} وثيقة`);
        totalImported += await writeBatchFirestore(db, collection, batch);
        if (batch.length < PAGE_LIMIT) break;
        page += 1;
        const next = await fetchGenericPage(collection, page, PAGE_LIMIT, sort);
        batch = next.docs;
      }
      console.log(`تم: Firestore ${firestorePath(collection)} → ${totalImported} وثيقة`);
      summary.push({ collection, ok: true, count: totalImported });
    } catch (e) {
      console.error(`فشل ${collection}:`, e.message || e);
      summary.push({ collection, ok: false, error: String(e.message || e) });
    }
  }

  console.log('\n========== ملخص الدُفعة ==========');
  summary.forEach((s) => {
    if (s.ok) console.log(`  ✓ ${s.collection}: ${s.count}`);
    else console.log(`  ✗ ${s.collection}: ${s.error}`);
  });
}

function parseArgs(argv) {
  const flags = new Set();
  const pos = [];
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (!a.startsWith('--')) {
      pos.push(a);
      continue;
    }
    if (a.includes('=')) {
      flags.add(a);
      continue;
    }
    const next = argv[i + 1];
    if (next && !next.startsWith('--')) {
      flags.add(`${a}=${next}`);
      i++;
    } else {
      flags.add(a);
    }
  }
  return { pos, flags };
}

function parseExtendedFlags(flags) {
  let pageLimit = null;
  let timeoutMs = null;
  let fsBatchMax = null;
  let pauseMs = null;
  let sortField = null;
  let sortDir = 'ASC';
  for (const f of flags) {
    if (f.startsWith('--limit=')) pageLimit = parseInt(f.slice('--limit='.length), 10);
    if (f.startsWith('--timeout=')) timeoutMs = parseInt(f.slice('--timeout='.length), 10);
    if (f.startsWith('--fs-batch=')) fsBatchMax = parseInt(f.slice('--fs-batch='.length), 10);
    if (f.startsWith('--pause-ms=')) pauseMs = parseInt(f.slice('--pause-ms='.length), 10);
    if (f.startsWith('--sort-field=')) sortField = f.slice('--sort-field='.length).trim();
    if (f.startsWith('--sort-dir=')) sortDir = f.slice('--sort-dir='.length).trim().toUpperCase() || 'ASC';
  }
  return {
    pageLimit:
      pageLimit != null && !Number.isNaN(pageLimit)
        ? Math.min(500, Math.max(1, pageLimit))
        : null,
    timeoutMs: timeoutMs != null && !Number.isNaN(timeoutMs) ? timeoutMs : null,
    fsBatchMax:
      fsBatchMax != null && !Number.isNaN(fsBatchMax)
        ? Math.min(500, Math.max(1, fsBatchMax))
        : null,
    pauseMs: pauseMs != null && !Number.isNaN(pauseMs) ? Math.max(0, pauseMs) : null,
    sortField: sortField && sortField.length > 0 ? sortField : null,
    sortDir: sortDir === 'DESC' ? 'DESC' : 'ASC',
  };
}

const { pos, flags } = parseArgs(process.argv.slice(2));
const cmd = pos[0];
const arg1 = pos[1];
const withAuth = flags.has('--auth');
let sortOpt = '"_id" ASC';
for (const f of flags) {
  if (f.startsWith('--sort=')) sortOpt = f.slice('--sort='.length);
}
const cliExt = parseExtendedFlags(flags);
if (cliExt.sortField) {
  sortOpt = `"${cliExt.sortField}" ${cliExt.sortDir}`;
}

async function main() {
  if (!cmd || cmd === 'help' || cmd === '-h') {
    console.log(`
الأوامر:
  node migrate.mjs userapp [--auth]
  node migrate.mjs firestore <اسم_الكولكشن> [--sort-field=DateCreated] [--sort-dir=ASC] [--limit 10] [--timeout 180000] [--fs-batch 10] [--pause-ms 500]
  node migrate.mjs batch
    → يترحّل بالترتيب: StoresModel ثم Core… والإعدادات والمحادثات… (قراءة فقط من الباك إند)
`);
    process.exit(0);
  }

  if (cmd === 'userapp') {
    await migrateUserapp(withAuth);
    return;
  }

  if (cmd === 'firestore') {
    if (!arg1) {
      console.error('حدد اسم الكولكشن: node migrate.mjs firestore CoreMainModel');
      process.exit(1);
    }
    const lim = cliExt.pageLimit ?? PAGE_LIMIT;
    const fsB = cliExt.fsBatchMax ?? (lim <= 25 ? Math.max(1, lim) : 450);
    await migrateFirestoreCollection(arg1, sortOpt, {
      pageLimit: lim,
      fsBatchMax: fsB,
      timeoutMs: cliExt.timeoutMs,
      pauseMs: cliExt.pauseMs ?? 0,
    });
    return;
  }

  if (cmd === 'batch') {
    await migrateBatch();
    return;
  }

  console.error('أمر غير معروف:', cmd);
  process.exit(1);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
