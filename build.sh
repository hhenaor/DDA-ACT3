#!/bin/bash
set -e

echo "Removing old APK..."
rm -f app-release.apk

echo "Building Flutter release APK..."
flutter build apk --release

echo "Copying APK to project root..."
cp build/app/outputs/flutter-apk/app-release.apk .

echo "Script finished. APK has been updated."