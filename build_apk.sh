#!/usr/bin/env bash
set -euo pipefail

# Optional: pass the Android project folder as the first argument.
PROJECT_DIR="${1:-.}"
BUILD_TYPE="${2:-debug}"

if [[ ! -f "$PROJECT_DIR/gradlew" && "$PROJECT_DIR" == "." && -f "android/gradlew" ]]; then
  PROJECT_DIR="android"
fi

if [[ ! -f "$PROJECT_DIR/gradlew" ]]; then
  echo "Error: Gradle wrapper not found in '$PROJECT_DIR'." >&2
  echo "Add the native Android project (gradlew, settings.gradle[.kts], and app module) first." >&2
  exit 1
fi

chmod +x "$PROJECT_DIR/gradlew"

case "$BUILD_TYPE" in
  debug)
    TASK="assembleDebug"
    APK_PATH="$PROJECT_DIR/app/build/outputs/apk/debug/app-debug.apk"
    OUTPUT_PATH="output/redapp-debug.apk"
    ;;
  release)
    TASK="assembleRelease"
    APK_PATH="$PROJECT_DIR/app/build/outputs/apk/release/app-release-unsigned.apk"
    OUTPUT_PATH="output/redapp-release-unsigned.apk"
    ;;
  *)
    echo "Usage: $0 [project-directory] [debug|release]" >&2
    exit 2
    ;;
esac

(
  cd "$PROJECT_DIR"
  ./gradlew "$TASK"
)

if [[ ! -f "$APK_PATH" ]]; then
  echo "Build finished, but expected APK was not found at: $APK_PATH" >&2
  exit 1
fi

mkdir -p output
cp "$APK_PATH" "$OUTPUT_PATH"
echo "APK built successfully: $OUTPUT_PATH"
