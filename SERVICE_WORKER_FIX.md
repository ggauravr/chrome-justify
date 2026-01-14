# Service Worker Reliability Fix

## Problem
The service worker was becoming inactive, causing the extension icon click to not work on tabs that were inactive for a while.

## Solution
Event listeners are now registered at the **top level** of the background script, not inside functions. This ensures they're registered every time the service worker starts (wakes up).

## Key Changes

1. **Top-level event listeners**: `chrome.action.onClicked` and `chrome.contextMenus.onClicked` are registered at the top level
2. **Startup handler**: Added `chrome.runtime.onStartup` to ensure context menus exist when Chrome restarts
3. **Better error handling**: Added try-catch and error checking for context menu creation
4. **Logging**: Added console logs to track when the service worker wakes up

## How It Works

When you click the extension icon:
1. Chrome automatically wakes up the service worker
2. The service worker script runs from the beginning
3. Event listeners are registered immediately (top-level code)
4. The `handleActionClick` function is called
5. The extension works as expected

## Testing

1. **Reload the extension**:
   - Go to `chrome://extensions/`
   - Click the reload icon on ChromeJustify

2. **Test on inactive tab**:
   - Open a tab and leave it inactive for a few minutes
   - Click the extension icon
   - Check the service worker console (click "service worker" link)
   - You should see: "ChromeJustify: Service worker active - Action clicked"

3. **Verify service worker wakes up**:
   - Open the service worker console
   - Leave it open
   - Click the extension icon on any tab
   - You should see the log message immediately

## If It Still Doesn't Work

1. Check the service worker console for errors
2. Make sure the extension is enabled
3. Try reloading the extension
4. Check if the tab URL is restricted (chrome://, about:, etc.)

## Technical Details

In Manifest V3, service workers are event-driven and can be terminated when inactive. However, Chrome automatically wakes them up when:
- An extension API event fires (like `chrome.action.onClicked`)
- A message is sent to the service worker
- A scheduled alarm fires

By registering listeners at the top level, we ensure they're always ready when the service worker wakes up.

