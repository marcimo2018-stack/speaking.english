import { useMemo, useState } from 'react';
import {
  Lock, CheckCircle2, ChevronDown, Play, Search, Compass, BookOpen, Loader2
} from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import { getLessonProgress, isLessonMastered, cn } from '../lib/utils.js';
import { MessagesSquare } from 'lucide-react';
import InstallCard from './InstallCard.jsx';

const NIVEIS = ['todos', 'a1', 'a2', 'b1', 'b2', 'c1', 'c2'];

function desbloqueada(modulo, indice, progressMap, livre) {
  if (livre) return true;
  if (indice === 0) return true;
  const anterior = modulo.lessons[indice - 1];
  return isLessonMastered(anterior, progressMap);
}

export default function HomeScreen({
  modules, loading, error, progressMap, profile, learningState, exploreMode, isAdmin, onSelectLesson, onRoleplay
}) {
  const [nivel, setNivel] = useState('todos');
  const [busca, setBusca] = useState('');
  const [abertos, setAbertos] = useState(() => new Set());
  const livre = Boolean(isAdmin || exploreMode);

  const lista = useMemo(() => {
    let m = modules ?? [];
    if (nivel !== 'todos') m = m.filter((x) => String(x.cefr_level ?? '').toLowerCase() === nivel);
    if (busca.trim()) {
      const q = busca.trim().toLowerCase();
      m = m
        .map((x) => ({ ...x, lessons: (x.lessons ?? []).filter((l) => l.title.toLowerCase().includes(q) || (x.title ?? '').toLowerCase().includes(q)) }))
        .filter((x) => x.lessons.length || (x.title ?? '').toLowerCase().includes(q));
    }
    return m;
  }, [modules, nivel, busca]);

  const proxima = useMemo(() => {
    for (const m of modules ?? []) {
      for (let i = 0; i < (m.lessons ?? []).length; i += 1) {
        const l = m.lessons[i];
        if (!desbloqueada(m, i, progressMap, livre)) continue;
        const p = getLessonProgress(l, progressMap);
        if (p.percent < 100) return l;
      }
    }
    return null;
  }, [modules, progressMap, livre]);

  function alternar(id) {
    setAbertos((atual) => {
      const novo = new Set(atual);
      if (novo.has(id)) novo.delete(id); else novo.add(id);
      return novo;
    });
  }

  if (loading) {
    return <div className="flex min-h-[50vh] items-center justify-center"><Loader2 className="animate-spin text-blue-600" size={32} /></div>;
  }

  return (
    <div className="mx-auto max-w-3xl pb-8">
      <Card className="app-hero animate-fade-in-up border-0 p-5 text-white">
        <div className="flex items-center gap-3">
          <img src="/logo-bandeiras.svg" alt="" className="h-12 w-12 rounded-2xl" />
          <div className="min-w-0">
            <h1 className="truncate text-xl font-extrabold">Olá{profile?.name ? ', ' + profile.name.split(' ')[0] : ''}!</h1>
            <p className="text-sm text-blue-100">Seu curso de inglês, do zero à fluência</p>
          </div>
        </div>

        {proxima && (
          <button
            onClick={() => onSelectLesson(proxima.id)}
            className="mt-4 flex w-full items-center justify-between gap-3 rounded-2xl bg-white px-4 py-3 text-left text-slate-900 shadow active:scale-[0.99]"
          >
            <span className="min-w-0">
              <span className="block text-xs font-bold uppercase text-blue-700">Continuar</span>
              <span className="block truncate text-sm font-extrabold">{proxima.title}</span>
            </span>
            <Play size={20} className="shrink-0 text-blue-700" />
          </button>
        )}
      </Card>

      <Card className="mt-4 p-4">
        <div className="flex items-center gap-3">
          <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl bg-violet-50 text-violet-600">
            <MessagesSquare size={20} />
          </span>
          <div className="min-w-0 flex-1">
            <p className="text-base font-extrabold text-slate-900">Conversação com IA</p>
            <p className="text-xs text-slate-500">Pratique diálogos reais: a IA faz o interlocutor e você responde falando.</p>
          </div>
          <Button size="sm" variant="outline" onClick={() => onRoleplay?.()}>Praticar</Button>
        </div>
      </Card>
      <InstallCard />

      {error && <Alert variant="error" className="mt-4">{error}</Alert>}

      {livre && (
        <Alert variant="success" className="mt-4">
          <span className="inline-flex items-center gap-2">
            <Compass size={16} />
            {isAdmin ? 'Administrador: acesso livre a todos os módulos.' : 'Modo exploração ativo: todas as lições liberadas.'}
          </span>
        </Alert>
      )}

      <div className="sticky top-16 z-30 -mx-4 mt-4 bg-slate-50/95 px-4 py-3 backdrop-blur dark:bg-slate-900/95">
        <div className="no-scrollbar flex gap-2 overflow-x-auto pb-1">
          {NIVEIS.map((n) => (
            <button
              key={n}
              onClick={() => setNivel(n)}
              className={cn(
                'shrink-0 rounded-full px-4 py-2 text-sm font-extrabold uppercase transition',
                nivel === n ? 'bg-blue-600 text-white shadow' : 'bg-white text-slate-600 border border-slate-200'
              )}
            >
              {n}
            </button>
          ))}
        </div>

        <div className="mt-2 flex items-center gap-2 rounded-2xl border border-slate-200 bg-white px-3 py-2">
          <Search size={16} className="text-slate-400" />
          <input
            value={busca}
            onChange={(e) => setBusca(e.target.value)}
            placeholder="Buscar aula ou módulo"
            className="w-full bg-transparent text-sm outline-none placeholder:text-slate-400"
          />
        </div>
      </div>

      <div className="mt-2 space-y-3">
        {lista.map((m) => {
          const licoes = m.lessons ?? [];
          const feitas = licoes.filter((l) => getLessonProgress(l, progressMap).percent === 100).length;
          const pct = licoes.length ? Math.round(feitas / licoes.length * 100) : 0;
          const aberto = abertos.has(m.id) || Boolean(busca.trim());

          return (
            <Card key={m.id} className="overflow-hidden p-0">
              <button
                onClick={() => alternar(m.id)}
                className="flex w-full items-center gap-3 p-4 text-left active:bg-slate-50 dark:active:bg-slate-800"
              >
                <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl bg-blue-50 text-blue-700">
                  <BookOpen size={20} />
                </span>
                <span className="min-w-0 flex-1">
                  <span className="flex items-center gap-2">
                    <Badge className="bg-slate-100 text-slate-700 uppercase">{m.cefr_level}</Badge>
                    <span className="text-xs font-bold text-slate-500">{feitas}/{licoes.length}</span>
                  </span>
                  <span className="mt-1 block truncate text-base font-extrabold text-slate-900">{m.title}</span>
                  <span className="mt-2 block h-1.5 overflow-hidden rounded-full bg-slate-100">
                    <span className="block h-full rounded-full bg-emerald-500" style={{ width: pct + '%' }} />
                  </span>
                </span>
                <ChevronDown size={20} className={cn('shrink-0 text-slate-400 transition', aberto && 'rotate-180')} />
              </button>

              {aberto && (
                <div className="border-t border-slate-100">
                  {licoes.map((l, i) => {
                    const p = getLessonProgress(l, progressMap);
                    const liberada = desbloqueada(m, i, progressMap, livre);
                    const dominada = isLessonMastered(l, progressMap);

                    return (
                      <button
                        key={l.id}
                        onClick={() => onSelectLesson(l.id)}
                        className={cn(
                          'flex w-full items-center gap-3 px-4 py-4 text-left transition',
                          liberada ? 'active:bg-slate-50 dark:active:bg-slate-800' : 'opacity-50'
                        )}
                      >
                        <span className={cn(
                          'flex h-9 w-9 shrink-0 items-center justify-center rounded-full text-sm font-extrabold',
                          dominada ? 'bg-emerald-100 text-emerald-700' : liberada ? 'bg-blue-100 text-blue-700' : 'bg-slate-100 text-slate-400'
                        )}>
                          {dominada ? <CheckCircle2 size={18} /> : liberada ? i + 1 : <Lock size={16} />}
                        </span>
                        <span className="min-w-0 flex-1">
                          <span className="block truncate text-sm font-bold text-slate-900">{l.title}</span>
                          <span className="mt-1 block text-xs font-bold text-slate-500">
                            {p.completed}/{p.total} exercícios · {p.percent}%
                          </span>
                        </span>
                        {liberada && <Play size={16} className="shrink-0 text-slate-300" />}
                      </button>
                    );
                  })}
                  {!licoes.length && <p className="p-4 text-sm text-slate-500">Nenhuma lição neste módulo.</p>}
                </div>
              )}
            </Card>
          );
        })}

        {!lista.length && <Alert variant="info">Nenhum módulo encontrado com esse filtro.</Alert>}
      </div>
    </div>
  );
}