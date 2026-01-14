chrome.action.onClicked.addListener((tab) => {
  if (!tab.id) return;

  chrome.scripting.executeScript({
    target: { tabId: tab.id },
    func: toggleJustification
  });
});

/**
 * This function runs inside the web page.
 * It injects the styles if they don't exist, and toggles the class.
 */
function toggleJustification() {
  const CLASS_NAME = 'extension-justified-mode-active';
  const STYLE_ID = 'extension-justified-style-block';

  // 1. Check if we have already added our CSS rules to this page.
  if (!document.getElementById(STYLE_ID)) {
    const style = document.createElement('style');
    style.id = STYLE_ID;
    style.textContent = `
      body.${CLASS_NAME} p,
      body.${CLASS_NAME} li,
      body.${CLASS_NAME} dd,
      body.${CLASS_NAME} blockquote,
      body.${CLASS_NAME} article {
        text-align: justify !important;
        text-justify: inter-word !important; /* Smarter spacing */
        hyphens: auto !important; /* Prevents "rivers" of white space */
      }
    `;
    document.head.appendChild(style);
  }

  // 2. Toggle the class on the body to switch modes
  document.body.classList.toggle(CLASS_NAME);
}