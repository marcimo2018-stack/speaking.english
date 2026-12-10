let cache = null;

export async function carregarConteudoLocal() {
  if (cache) return cache;

  const res = await fetch('/conteudo.json', { cache: 'force-cache' });
  if (!res.ok) throw new Error('conteudo.json indisponivel');
  const pacote = await res.json();

  const modulos = (pacote.modules ?? []).map((m) => ({ ...m, published: true, lessons: [] }));
  const porModulo = new Map(modulos.map((m) => [m.id, m]));
  const licoes = (pacote.lessons ?? []).map((l) => ({ ...l, published: true, exercises: [] }));
  const porLicao = new Map(licoes.map((l) => [l.id, l]));

  for (const l of licoes) {
    const m = porModulo.get(l.module_id);
    if (m) m.lessons.push(l);
  }

  for (const e of pacote.exercises ?? []) {
    const l = porLicao.get(e.lesson_id);
    if (l) l.exercises.push({ ...e, published: true });
  }

  for (const m of modulos) {
    m.lessons.sort((a, b) => a.position - b.position);
    for (const l of m.lessons) l.exercises.sort((a, b) => a.position - b.position);
  }

  modulos.sort((a, b) => a.position - b.position);
  cache = modulos;
  return cache;
}

export function limparCacheConteudo() {
  cache = null;
}