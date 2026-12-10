let deferred = null;
const ouvintes = new Set();

if (typeof window !== 'undefined') {
  window.addEventListener('beforeinstallprompt', (e) => {
    e.preventDefault();
    deferred = e;
    ouvintes.forEach((fn) => fn());
  });
  window.addEventListener('appinstalled', () => {
    deferred = null;
    ouvintes.forEach((fn) => fn());
  });
}

export function aoMudar(fn) {
  ouvintes.add(fn);
  return () => ouvintes.delete(fn);
}

export function podeInstalar() {
  return Boolean(deferred);
}

export function jaInstalado() {
  if (typeof window === 'undefined') return false;
  return window.matchMedia('(display-mode: standalone)').matches || window.navigator.standalone === true;
}

export function ehIOS() {
  if (typeof window === 'undefined') return false;
  return /iphone|ipad|ipod/i.test(window.navigator.userAgent);
}

export async function instalar() {
  if (!deferred) return { ok: false, motivo: 'sem-prompt' };
  deferred.prompt();
  const escolha = await deferred.userChoice;
  deferred = null;
  ouvintes.forEach((fn) => fn());
  return { ok: escolha.outcome === 'accepted', motivo: escolha.outcome };
}