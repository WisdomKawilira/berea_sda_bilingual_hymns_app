#!/bin/bash

echo "=== Starting Flutter Release Builds ==="

# Create releases folder
mkdir -p releases

# 1️⃣ Android APK
echo "Building Android APK..."
flutter build apk --release
cp build/app/outputs/flutter-apk/app-release.apk releases/app-release.apk
echo "✅ Android APK ready!"

# Optional: Split per ABI
# flutter build apk --split-per-abi

# 2️⃣ Windows EXE
echo "Building Windows executable..."
flutter build windows --release
cp build/windows/runner/Release/your_app.exe releases/your_app.exe
echo "✅ Windows EXE ready!"

# 3️⃣ Linux executable
echo "Building Linux executable..."
flutter build linux --release
cp -r build/linux/x64/release/bundle releases/linux_bundle
echo "✅ Linux bundle ready!"

# 4️⃣ Web build
echo "Building Web version..."
flutter build web --release
cp -r build/web releases/web_build
echo "✅ Web build ready!"

# 5️⃣ iOS (optional, requires Mac)
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Building iOS version..."
    flutter build ios --release
    cp -r build/ios/iphoneos/Runner.app releases/ios_runner.app
    echo "✅ iOS build ready (local install only)!"
else
    echo "Skipping iOS build (Mac required)."
fi

echo "=== All builds finished! Check the releases/ folder ==="
