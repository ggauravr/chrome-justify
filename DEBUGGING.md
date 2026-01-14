# Debugging ChromeJustify Extension

## Step 1: Check Background Script Console

1. Open Chrome Extensions page: `chrome://extensions/`
2. Find "ChromeJustify" extension
3. Click "service worker" link (or "Inspect views: service worker")
4. This opens the background script console
5. Click the extension icon on a webpage
6. Look for any error messages in the console

## Step 2: Check Content Script on the Page

1. Go to the webpage where you're testing
2. Open Developer Tools (F12 or Right-click → Inspect)
3. Go to the Console tab
4. Type: `window.chromeJustify`
5. You should see an object with `toggleJustify` and `applyAlignment` methods
6. If it's undefined, the content script didn't load properly

## Step 3: Check for Errors

In the page's console, look for:
- Any red error messages
- Messages starting with "ChromeJustify:"

## Step 4: Manual Test

In the page console, try:
```javascript
window.chromeJustify.toggleJustify()
```

If this works, the content script is fine and the issue is with the background script communication.

## Step 5: Check Extension Permissions

1. Go to `chrome://extensions/`
2. Find ChromeJustify
3. Make sure it's enabled
4. Check if there are any permission warnings

## Common Issues:

1. **Content script not loading**: Check if the page URL is restricted (chrome://, about:, etc.)
2. **Script injection failing**: Check background script console for errors
3. **CSS not applying**: Check if styles.css is loaded (look in Elements tab → Styles)
4. **Body class not added**: Check if `document.body.classList` contains `jr-justify-mode`

