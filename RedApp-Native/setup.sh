#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

npm install
if [ ! -d android ]; then
  npx cap add android
fi

mkdir -p android/app/src/main/java/com/redapp/app
cp native/CallMessagingService.java android/app/src/main/java/com/redapp/app/
cp native/MainActivity.java android/app/src/main/java/com/redapp/app/MainActivity.java

if [ -f google-services.json ]; then
  cp google-services.json android/app/google-services.json
fi

MANIFEST="android/app/src/main/AndroidManifest.xml"
if ! grep -q "CallMessagingService" "$MANIFEST"; then
  sed -i 's#</application>#<service android:name=".CallMessagingService" android:exported="false"><intent-filter android:priority="100"><action android:name="com.google.firebase.MESSAGING_EVENT"/></intent-filter></service></application>#' "$MANIFEST"
  sed -i 's#<application#<uses-permission android:name="android.permission.USE_FULL_SCREEN_INTENT"/><uses-permission android:name="android.permission.POST_NOTIFICATIONS"/><application#' "$MANIFEST"
fi

npx cap sync android
echo "Capacitor Android project prepared."
