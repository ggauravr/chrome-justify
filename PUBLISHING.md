# Publishing ChromeJustify to Chrome Web Store

## Prerequisites

1. **Chrome Web Store Developer Account**
   - Go to https://chrome.google.com/webstore/devconsole
   - Sign in with your Google account
   - Pay the one-time $5 registration fee (if not already paid)
   - Complete the developer account setup

## Step 1: Prepare Your Extension Package

### Files to Include in ZIP:
- ✅ `manifest.json`
- ✅ `background.js`
- ✅ `content.js`
- ✅ `styles.css`
- ✅ `icons/icon16.png`
- ✅ `icons/icon48.png`
- ✅ `icons/icon128.png`

### Files to EXCLUDE from ZIP:
- ❌ `node_modules/` (development dependency)
- ❌ `package.json` and `package-lock.json` (not needed for extension)
- ❌ `generate-icons.html` and `generate-icons.js` (development tools)
- ❌ `spec.md`, `DEBUGGING.md`, `PUBLISHING.md` (documentation)
- ❌ `.git/` (version control)
- ❌ Any other development files

### Create the ZIP file:

1. Create a clean directory with only the required files
2. Or use the provided `package-extension.sh` script
3. ZIP the contents (not the folder itself)

## Step 2: Prepare Store Listing Assets

### Required Assets:

1. **Promotional Images** (required):
   - **Small promotional tile**: 440x280px (optional but recommended)
   - **Marquee promotional tile**: 920x680px (optional but recommended)
   - **Large promotional tile**: 1400x560px (optional but recommended)

2. **Screenshots** (at least 1, up to 5):
   - Minimum: 1280x800px or 640x400px
   - Recommended: 1280x800px
   - Show your extension in action
   - Can be PNG or JPEG

3. **Store Icon**:
   - 128x128px PNG (you already have this: `icons/icon128.png`)

### Store Listing Information:

1. **Name**: ChromeJustify (or your preferred name, max 45 characters)

2. **Summary**: Short description (max 132 characters)
   - Example: "Toggle text justification on any webpage with one click. Supports left, right, and justified alignment."

3. **Description**: Detailed description (max 16,000 characters)
   ```
   ChromeJustify is a lightweight Chrome extension that allows you to toggle text justification on any webpage with a single click.

   Features:
   - One-click toggle: Click the extension icon to justify text on the current page
   - Context menu support: Right-click anywhere and choose from "Align Left", "Align Right", or "Justify"
   - Smart targeting: Only affects main content (paragraphs, lists, blockquotes) while preserving navigation and UI elements
   - Automatic hyphenation: Uses CSS hyphens to prevent awkward spacing
   - State persistence: Remembers your preference per page
   - Works with dynamic content: Automatically applies to new content loaded via infinite scroll or AJAX

   How to use:
   1. Click the ChromeJustify icon in your toolbar to toggle justification
   2. Or right-click on any page and select "JustifyReader" → "Justify"
   3. Click again to turn it off

   Privacy:
   - No data collection
   - No external requests
   - All processing happens locally in your browser
   - Uses Chrome's storage API only to remember your preferences
   ```

4. **Category**: Choose from:
   - Productivity
   - Accessibility
   - Developer Tools
   - (Most appropriate: Productivity or Accessibility)

5. **Language**: Select your primary language (default: English)

6. **Privacy Practices** (if applicable):
   - Single purpose: Yes (modifies web page appearance)
   - User data: No user data collected
   - Host permissions: Uses activeTab (no persistent host permissions)

## Step 3: Upload to Chrome Web Store

1. Go to https://chrome.google.com/webstore/devconsole
2. Click "New Item"
3. Upload your ZIP file
4. Fill out the store listing form with:
   - Name
   - Summary
   - Description
   - Category
   - Language
   - Upload screenshots
   - Upload promotional images (optional)
5. Set visibility:
   - **Unlisted**: Only people with the link can install
   - **Public**: Anyone can find and install
6. Click "Submit for Review"

## Step 4: Review Process

- **Review time**: Usually 1-3 business days (can be longer)
- **Review criteria**:
  - Functionality works as described
  - No malicious code
  - Privacy policy (if collecting data)
  - Single purpose compliance
  - Permissions justification

### Common Rejection Reasons:

1. **Missing Privacy Policy**: If you collect any user data, you need a privacy policy URL
2. **Permissions not justified**: Make sure your permissions are necessary
3. **Single purpose violation**: Extension should do one thing well
4. **Functionality issues**: Extension doesn't work as described

### For ChromeJustify:

- ✅ No user data collection → No privacy policy needed
- ✅ Permissions are minimal and justified (activeTab, scripting, contextMenus, storage)
- ✅ Single purpose: Text alignment/justification
- ✅ Should pass review easily

## Step 5: After Approval

1. Your extension will be live on the Chrome Web Store
2. Users can install it from the store
3. You'll receive notifications about:
   - New installs
   - User reviews
   - Crashes/errors (if any)

## Step 6: Updates

When you want to update:

1. Update `version` in `manifest.json` (e.g., "1.0.1")
2. Create a new ZIP with updated files
3. Go to your extension in the developer dashboard
4. Click "Package" → "Upload Updated Package"
5. Upload the new ZIP
6. Optionally update the description/changelog
7. Submit for review (updates usually review faster)

## Tips for Success

1. **Test thoroughly** before submitting
2. **Take good screenshots** showing the extension in action
3. **Write a clear description** explaining what it does and why it's useful
4. **Respond to user reviews** (helps with visibility)
5. **Update regularly** to fix bugs and add features

## Resources

- [Chrome Web Store Developer Dashboard](https://chrome.google.com/webstore/devconsole)
- [Chrome Web Store Developer Program Policies](https://developer.chrome.com/docs/webstore/program-policies/)
- [Publishing Your Extension](https://developer.chrome.com/docs/webstore/publish/)

