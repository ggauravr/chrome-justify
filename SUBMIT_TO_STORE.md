# Submit ChromeJustify to Chrome Web Store

## ✅ Package Ready
Your extension package is ready: **`chromejustify.zip`**

## Step 1: Developer Account Setup

1. Go to https://chrome.google.com/webstore/devconsole
2. Sign in with your Google account
3. If this is your first time:
   - Pay the **one-time $5 registration fee**
   - Complete the developer account agreement

## Step 2: Upload Extension

1. In the Chrome Web Store Developer Dashboard, click **"New Item"**
2. Click **"Choose File"** and select `chromejustify.zip`
3. Click **"Upload"**
4. Wait for upload to complete

## Step 3: Fill Out Store Listing

### Required Information:

**Name:** 
```
ChromeJustify
```
(Max 45 characters)

**Summary:**
```
Toggle text justification on any webpage with one click. Supports left, right, and justified alignment.
```
(Max 132 characters)

**Description:**
```
ChromeJustify is a lightweight Chrome extension that allows you to toggle text justification on any webpage with a single click.

Features:
• One-click toggle: Click the extension icon to justify text on the current page
• Context menu support: Right-click anywhere and choose from "Align Left", "Align Right", or "Justify"
• Smart targeting: Only affects main content (paragraphs, lists, blockquotes) while preserving navigation and UI elements
• Automatic hyphenation: Uses CSS hyphens to prevent awkward spacing
• State persistence: Remembers your preference per page
• Works with dynamic content: Automatically applies to new content loaded via infinite scroll or AJAX

How to use:
1. Click the ChromeJustify icon in your toolbar to toggle justification
2. Or right-click on any page and select "JustifyReader" → "Justify"
3. Click again to turn it off

Privacy:
• No data collection
• No external requests
• All processing happens locally in your browser
• Uses Chrome's storage API only to remember your preferences
```
(Max 16,000 characters)

**Category:**
Select: **Productivity** (or Accessibility)

**Language:**
Select: **English (United States)**

### Store Assets:

**Store Icon:**
- Upload: `icons/icon128.png` (already 128x128px)

**Screenshots (Required - at least 1, up to 5):**
- Minimum size: 1280x800px or 640x400px
- Recommended: 1280x800px
- Show your extension in action (before/after text justification)
- Format: PNG or JPEG

**Promotional Images (Optional but recommended):**
- Small promotional tile: 440x280px
- Marquee promotional tile: 920x680px  
- Large promotional tile: 1400x560px

## Step 4: Privacy & Compliance

**Single Purpose:**
- ✅ Yes - The extension has a single purpose: text alignment/justification

**User Data:**
- ✅ No user data collected
- ✅ No privacy policy required (no data collection)

**Permissions Justification:**
- `activeTab`: To access the current tab when icon is clicked
- `scripting`: To inject content script for text alignment
- `contextMenus`: To show context menu options
- `storage`: To remember alignment preference per page (local only)

## Step 5: Distribution

**Visibility:**
- Choose **"Public"** (anyone can find and install)
- Or **"Unlisted"** (only people with the link can install)

**Regions:**
- Leave default (all regions) or select specific regions

## Step 6: Submit for Review

1. Review all information
2. Click **"Submit for Review"**
3. You'll see a confirmation message

## Step 7: Wait for Review

- **Review time:** Usually 1-3 business days
- **Status updates:** You'll receive email notifications
- **If rejected:** Check the rejection reason and fix issues

## After Approval

Once approved:
- Your extension will be live on the Chrome Web Store
- Users can search and install it
- You'll receive notifications about installs and reviews

## Updating Later

To update your extension:
1. Update `version` in `manifest.json` (e.g., "1.0.1")
2. Run `./package-extension.sh` to create new ZIP
3. Go to your extension in the dashboard
4. Click "Package" → "Upload Updated Package"
5. Upload the new ZIP and submit

## Tips

- ✅ Test thoroughly before submitting
- ✅ Take clear screenshots showing the extension working
- ✅ Write a clear, helpful description
- ✅ Respond to user reviews after launch
- ✅ Keep the extension updated

## Need Help?

- [Chrome Web Store Developer Dashboard](https://chrome.google.com/webstore/devconsole)
- [Publishing Guide](https://developer.chrome.com/docs/webstore/publish/)
- [Developer Policies](https://developer.chrome.com/docs/webstore/program-policies/)

Good luck! 🚀

