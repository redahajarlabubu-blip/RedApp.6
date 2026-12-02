const { onCall, HttpsError } = require("firebase-functions/v2/https");
const admin = require("firebase-admin");
admin.initializeApp();

exports.sendCall = onCall(async (request) => {
  if (!request.auth) throw new HttpsError("unauthenticated", "Login required");
  const { toUserId, callerName } = request.data || {};
  if (typeof toUserId !== "string" || !toUserId.trim()) {
    throw new HttpsError("invalid-argument", "toUserId is required");
  }
  const user = await admin.firestore().doc(`users/${toUserId}`).get();
  const token = user.get("fcmToken");
  if (!token) throw new HttpsError("not-found", "User has no device token");

  await admin.messaging().send({
    token,
    data: {
      type: "call",
      callerName: typeof callerName === "string" ? callerName : "Someone",
      callId: String(Date.now())
    },
    android: { priority: "high", ttl: 30000 }
  });
  return { ok: true };
});