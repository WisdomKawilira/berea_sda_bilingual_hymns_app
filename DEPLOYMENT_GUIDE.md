# Berea SDA Bilingual Hymnal App - Deployment Guide

## For Linux Deployment
1. Run `flutter build linux --release`
2. The built application will be in `build/linux/x64/release/bundle/`
3. You can distribute this as:
   - AppImage: Package the bundle folder as an AppImage
   - Snap package: Create a snapcraft.yaml and build a snap
   - Flatpak: Create a flatpak manifest

## For Web Deployment
1. Run `flutter build web --release`
2. The built web files will be in `build/web/`
3. Upload all files in this folder to your web server
4. Ensure your server is configured to serve:
   - index.html as the default document
   - Flutter's JavaScript and asset files with correct MIME types

## For Android Deployment
1. Run `flutter build apk --release` or `flutter build appbundle --release`
2. Upload the APK to Google Play Store or distribute directly

## For iOS Deployment
1. Connect a Mac with Xcode installed
2. Run `flutter build ios --release`
3. Open ios/Runner.xcworkspace in Xcode
4. Archive and distribute through App Store Connect

## Important Notes
- Ensure all JSON files in assets/hymns/ contain valid JSON (even if empty arrays)
- Test all functionality before deployment
- The app will work with empty hymn files but won't display any content
- Add real hymn data to the JSON files when available
