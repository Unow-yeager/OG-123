#!/bin/bash

# Project OG Module 2 - Quick Reference Commands
# Usage: Save this as setup.sh and run: bash setup.sh

echo "🚀 Project OG Module 2 - Setup Assistant"
echo "=========================================="
echo ""

# Check Flutter installation
echo "📱 Checking Flutter installation..."
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter not found. Please install Flutter from https://flutter.dev"
    exit 1
fi
echo "✅ Flutter found: $(flutter --version)"

# Check Dart installation
echo "📝 Checking Dart installation..."
if ! command -v dart &> /dev/null; then
    echo "❌ Dart not found."
    exit 1
fi
echo "✅ Dart found: $(dart --version)"

# Get dependencies
echo ""
echo "📦 Installing dependencies..."
flutter pub get
echo "✅ Dependencies installed"

# Generate firebase options (if needed)
echo ""
echo "🔥 Firebase Configuration"
echo "1. Install FlutterFire CLI: dart pub global activate flutterfire_cli"
echo "2. Run: flutterfire configure --project=project-og"
echo "3. Or manually update lib/firebase_options.dart with credentials"

# Run app
echo ""
echo "✨ Ready to run!"
echo "Run: flutter run"
echo ""
echo "📚 Documentation:"
echo "  - README.md - Project overview"
echo "  - ARCHITECTURE_GUIDE.md - Architecture details"
echo "  - IMPLEMENTATION_GUIDE.md - Step-by-step guide"
echo "  - ADVANCED_FEATURES.md - Advanced features"
echo ""
echo "🎯 Next Steps:"
echo "1. Update firebase_options.dart with your credentials"
echo "2. Read IMPLEMENTATION_GUIDE.md"
echo "3. Follow the setup instructions"
echo "4. Start development!"
