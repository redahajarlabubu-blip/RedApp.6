# RedApp Native Android setup

This folder packages the existing RedApp messenger in a Capacitor 7 Android app. The original messenger UI is copied from RedApp.6 into www/app.html; www/index.html opens it.

## Build in GitHub Actions
Push to main or manually run **Build Android APK** from the Actions tab. The workflow installs Node 20, generates the Android project with Capacitor, installs JDK 17 and Android SDK, builds a debug APK, and uploads it as an artifact.

## Firebase setup
For real push notifications, add the Firebase Android app with package name com.redapp.app to Firebase project final-2ccdd. Download google-services.json and add it to this folder. Do not commit private service-account credentials. The google-services.json client config is required for FCM registration.

## FCM token storage
The web bridge dispatches redapp-fcm-token after obtaining the token. The app must save that token to users/{uid}.fcmToken in Firestore after the authenticated user logs in. This repository's existing app.html does not currently expose Firebase Auth/Firestore objects, so this persistence step must be connected to the app's actual sign-in implementation before push calls can be delivered.

## Incoming calls
Deploy the callable function in functions/ using Firebase CLI and a Blaze plan:
firebase deploy --only functions
Call sendCall with { toUserId, callerName } from an authenticated client. Android 14+ may require the user to allow full-screen notifications for RedApp. Test on a physical device with notification permission enabled. Disable battery optimization if the phone manufacturer blocks background delivery.

## Local setup
Install Node.js 20 and Android Studio, put google-services.json next to setup.sh, then run:
./setup.sh
npx cap open android
