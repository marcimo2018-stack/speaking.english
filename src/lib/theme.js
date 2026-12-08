const KEY = 'english_ai_theme';

export function applyTheme(theme) {
  const dark = theme === 'dark';
  document.documentElement.classList.toggle('dark', dark);

  const meta = document.querySelector('meta[name="theme-color"]');
  if (meta) meta.setAttribute('content', dark ? '#070d1a' : '#2563eb');
}

export function initTheme() {
  let stored = null;
  try { stored = window.localStorage.getItem(KEY); } catch { stored = null; }

  if (stored === 'dark' || stored === 'light') {
    applyTheme(stored);
    return stored;
  }

  const prefersDark = window.matchMedia?.('(prefers-color-scheme: dark)')?.matches;
  const theme = prefersDark ? 'dark' : 'light';
  applyTheme(theme);
  return theme;
}

export function saveTheme(theme) {
  try { window.localStorage.setItem(KEY, theme); } catch { /* ignora */ }
  applyTheme(theme);
}