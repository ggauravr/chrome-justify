#!/bin/bash

# Script to package ChromeJustify extension for Chrome Web Store submission
# This creates a clean ZIP file with only the necessary files

set -e

EXTENSION_NAME="ChromeJustify"
PACKAGE_DIR="chromejustify-package"
ZIP_FILE="chromejustify.zip"

echo "📦 Packaging $EXTENSION_NAME for Chrome Web Store..."

# Clean up any existing package
rm -rf "$PACKAGE_DIR"
rm -f "$ZIP_FILE"

# Create package directory
mkdir -p "$PACKAGE_DIR"
mkdir -p "$PACKAGE_DIR/icons"

# Copy required files
echo "Copying manifest.json..."
cp manifest.json "$PACKAGE_DIR/"

echo "Copying JavaScript files..."
cp background.js "$PACKAGE_DIR/"
cp content.js "$PACKAGE_DIR/"

echo "Copying CSS files..."
cp styles.css "$PACKAGE_DIR/"

echo "Copying icons..."
cp icons/icon16.png "$PACKAGE_DIR/icons/"
cp icons/icon48.png "$PACKAGE_DIR/icons/"
cp icons/icon128.png "$PACKAGE_DIR/icons/"

# Create ZIP file
echo "Creating ZIP file..."
cd "$PACKAGE_DIR"
zip -r "../$ZIP_FILE" . -x "*.DS_Store" "*.git*"
cd ..

# Clean up package directory
rm -rf "$PACKAGE_DIR"

echo "✅ Package created: $ZIP_FILE"
echo ""
echo "📋 Next steps:"
echo "1. Go to https://chrome.google.com/webstore/devconsole"
echo "2. Click 'New Item'"
echo "3. Upload $ZIP_FILE"
echo "4. Fill out the store listing form"
echo "5. Submit for review"
echo ""
echo "See PUBLISHING.md for detailed instructions."

