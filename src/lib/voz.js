const KEY = 'english_ai_voz';

export function getVoz() {
  try {
    return window.localStorage.getItem(KEY) === 'm' ? 'm' : 'f';
  } catch {
    return 'f';
  }
}

export function setVoz(v) {
  try {
    window.localStorage.setItem(KEY, v === 'm' ? 'm' : 'f');
  } catch { /* ignora */ }
}

export function urlDoExercicio(data) {
  if (!data) return undefined;
  const v = getVoz();
  return data['audio_url_' + v] || data.audio_url || undefined;
}

export function urlAmostra(v) {
  const base = import.meta.env.VITE_SUPABASE_URL;
  if (!base) return undefined;
  return base + '/storage/v1/object/public/audios/amostra-' + (v === 'm' ? 'm' : 'f') + '.wav';
}