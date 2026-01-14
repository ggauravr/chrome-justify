Prompt: I need you to write the complete code for a Chrome Extension (Manifest V3) called "ChromeJustify".

1. High-Level Functionality:

Primary Action (Toolbar Icon Click): Toggles text-align: justify on the current page's main text content.

Secondary Action (Context Menu): When right-clicking anywhere on the page, show a menu "JustifyReader" with sub-options: "Align Left", "Align Right", "Justify".

Visuals: When active, the text must use hyphens: auto to prevent spacing issues.

2. Technical Architecture:

A. manifest.json

Manifest Version: 3

Permissions: activeTab, scripting, contextMenus, storage.

Action: Define a default icon.

Background: Service worker (background.js).

B. background.js (Service Worker)

Initialization: On runtime.onInstalled, create the context menus (id: "parent-menu", children: "left", "right", "justify").

Event Listeners:

action.onClicked: Inject/execute a function in the active tab to toggle the "Justify" state.

contextMenus.onClicked: Inject/execute a function to apply the specific alignment selected (Left/Right/Justify).

C. content.js (The Logic)

State Management: Maintain a variable or check for the existence of a specific class on the <body> to know if formatting is currently active.

Targeting Logic (Crucial):

Do NOT apply styles broadly to * or body.

Target specific content tags: p, li, dd, dt, blockquote.

Optional refinement: Target div or span only if they contain text nodes with length > 60 characters.

Exclusion: Explicitly ignore nav, header, footer, code, pre, .button, button, input, textarea.

CSS Injection: Instead of inline styles (which are hard to revert), inject a <style> block or toggle classes on the body (e.g., jr-justify-mode, jr-left-mode).

Example CSS Logic:

CSS

body.jr-justify-mode p,
body.jr-justify-mode li {
    text-align: justify !important;
    hyphens: auto !important;
    text-justify: inter-word !important; /* For better browser support */
}
Reversibility: When toggled "Off", simply remove the class from the body. The site should return exactly to its original state.

D. styles.css

Create a dedicated CSS file to be injected via the scripting API or declared in content_scripts (if preferred), containing the classes for jr-justify, jr-left, jr-right.

Ensure !important is used to override site defaults.

3. Edge Case Handling Requirements:

Iframes: Ensure the script attempts to inject into frames if possible (allFrames: true in scripting API) or gracefully handles inability to access cross-origin frames.

Dynamic Content: If the user enables "Justify", set up a MutationObserver to watch for new added nodes (like infinite scroll text) and apply the class/style to them immediately. Disconnect the observer when toggled off.

4. Output: Please provide the file structure and the complete code for manifest.json, background.js, content.js, and styles.css. Ensure the code is clean, commented, and handles errors (e.g., trying to inject into restricted chrome:// pages).