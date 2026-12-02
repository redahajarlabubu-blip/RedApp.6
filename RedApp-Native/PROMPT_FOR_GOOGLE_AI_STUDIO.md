# RedApp native Android implementation brief

Existing project: https://github.com/redahajarlabubu-blip/RedApp.6
Firebase project ID: final-2ccdd
Android application ID: com.redapp.app

Use Capacitor 7 with plain HTML in www/. The native messenger screen is www/app.html and the Capacitor entry www/index.html redirects to it. Keep the existing RedApp appearance and behavior unchanged.

The project includes:
- Capacitor Firebase Messaging bridge at www/push.js
- Java FirebaseMessagingService for data-only high-priority call messages
- MainActivity lock-screen behavior
- Firebase callable Cloud Function sendCall
- setup.sh for generating and syncing the Android project

Important integration gap: current app.html has no Firebase Auth or Firestore SDK initialization, so it cannot yet save the device token to users/{uid}.fcmToken. Integrate that only after identifying the actual sign-in/authentication implementation. Do not invent Firebase credentials or claim push/call delivery works until configured and tested.
