(async function () {
  const C = window.Capacitor;
  if (!C || !C.isNativePlatform || !C.isNativePlatform()) return;
  try {
    const FM = C.Plugins.FirebaseMessaging;
    await FM.requestPermissions();
    const result = await FM.getToken();
    window.redappFcmToken = result.token;
    document.dispatchEvent(new CustomEvent("redapp-fcm-token", { detail: result.token }));
    console.log("FCM token received");
  } catch (error) {
    console.error("RedApp push setup failed", error);
  }
})();