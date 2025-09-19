#!/bin/bash

echo "🔧 Building Berea SDA Bilingual Hymnal App..."
echo "📋 Running flutter analyze..."

flutter analyze

echo "🧹 Cleaning build files..."
flutter clean

echo "📦 Getting dependencies..."
flutter pub get

echo "🏗️ Building Linux release..."
flutter build linux --release

echo "🌐 Building Web release..."
flutter build web --release

echo "✅ Build completed successfully!"
echo ""
echo "📁 Linux build: build/linux/x64/release/bundle/"
echo "📁 Web build: build/web/"
echo ""
echo "🚀 To deploy the web version, upload the contents of build/web/ to your web server"
echo "💻 For Linux, distribute the bundle folder as an AppImage or snap package"
