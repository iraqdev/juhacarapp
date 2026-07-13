const { onRequest } = require("firebase-functions/v2/https");
const { initializeApp } = require("firebase-admin/app");
const { getAuth } = require("firebase-admin/auth");

initializeApp();

function normalizePhone(value) {
  const trimmed = String(value || "").trim().replace(/\s+/g, "");
  if (trimmed.startsWith("+")) return trimmed;
  if (trimmed.startsWith("0")) return `+964${trimmed.substring(1)}`;
  if (trimmed.startsWith("964")) return `+${trimmed}`;
  return `+964${trimmed}`;
}

function phoneAliasEmail(phone) {
  return `${normalizePhone(phone).replace("+", "")}@auth.juhacar.app`;
}

exports.resetPasswordByVerifiedPhone = onRequest(async (req, res) => {
  res.set("Access-Control-Allow-Origin", "*");
  res.set("Access-Control-Allow-Methods", "POST, OPTIONS");
  res.set("Access-Control-Allow-Headers", "Content-Type");
  if (req.method === "OPTIONS") {
    return res.status(204).send("");
  }
  if (req.method !== "POST") {
    return res.status(405).json({ message: "Method not allowed" });
  }

  try {
    const idToken = String(req.body?.idToken || "").trim();
    const newPassword = String(req.body?.newPassword || "").trim();
    if (!idToken) {
      return res.status(400).json({ message: "Missing idToken" });
    }
    if (newPassword.length < 6) {
      return res.status(400).json({ message: "Password too short" });
    }

    const decoded = await getAuth().verifyIdToken(idToken);
    const phone = String(decoded.phone_number || "").trim();
    if (!phone) {
      return res.status(400).json({ message: "Phone number not verified" });
    }

    const aliasEmail = phoneAliasEmail(phone);
    const targetUser = await getAuth().getUserByEmail(aliasEmail);
    await getAuth().updateUser(targetUser.uid, { password: newPassword });

    return res.status(200).json({ success: true });
  } catch (error) {
    const msg = error?.message || "Unknown error";
    return res.status(500).json({ message: msg });
  }
});
