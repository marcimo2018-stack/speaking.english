import { ArrowLeft, Flame, Target, Trophy, TrendingUp, Puzzle, Headphones, Mic } from 'lucide-react';
import { Button, Card, Badge, ProgressRing } from './ui.jsx';
import { getExerciseTypeLabel, cn } from '../lib/utils.js';

function num(v, d = 0) {
  const n = Number(v);
  return Number.isFinite(n) ? n : d;
}

export default function StatsScreen({ profile, progressMap, learningState, modules, onBack }) {
  const registros = Object.values(progressMap ?? {});

  const tentados = registros.filter((r) => r && num(r.attempts) > 0);
  const concluidos = registros.filter((r) => r?.completed);
  const media = tentados.length
    ? Math.round(tentados.reduce((s, r) => s + num(r.score), 0) / tentados.length)
    : 0;

  const porTipo = { drag_drop: 0, dictation: 0, pronunciation: 0 };
  const todas = (modules ?? []).flatMap((m) => (m.lessons ?? []).flatMap((l) => l.exercises ?? []));
  for (const ex of todas) {
    const r = progressMap?.[ex.id];
    if (r?.completed && porTipo[ex.type] !== undefined) porTipo[ex.type] += 1;
  }

  const stats = learningState?.stats ?? {};
  const xp = num(profile?.xp ?? stats.xp, 0);
  const streak = num(profile?.streak_days ?? stats.streak, 0);
  const nivel = num(profile?.level ?? stats.level, 1);
  const cefr = String(profile?.cefr_level ?? learningState?.cefr_level ?? 'a1').toUpperCase();

  const cartoes = [
    { rotulo: 'Exercícios feitos', valor: concluidos.length, icone: Target, cor: 'text-blue-600 bg-blue-50' },
    { rotulo: 'Média geral', valor: media + '%', icone: TrendingUp, cor: 'text-emerald-600 bg-emerald-50' },
    { rotulo: 'Dias seguidos', valor: streak, icone: Flame, cor: 'text-orange-500 bg-orange-50' },
    { rotulo: 'XP total', valor: xp, icone: Trophy, cor: 'text-amber-500 bg-amber-50' }
  ];

  return (
    <div className="mx-auto max-w-3xl">
      <Button variant="ghost" size="sm" onClick={() => onBack?.()}>
        <ArrowLeft size={16} />
        Voltar ao início
      </Button>
      <Card className="app-hero animate-fade-in-up border-0 p-5 text-white">
        <div className="flex items-center justify-between gap-4">
          <div>
            <Badge className="bg-white/15 text-white">Nível CEFR {cefr}</Badge>
            <h1 className="mt-3 text-2xl font-extrabold">Suas estatísticas</h1>
            <p className="mt-1 text-sm text-blue-100">Nível de jogo {nivel}</p>
          </div>
          <ProgressRing value={media} size={76} stroke={8} className="shrink-0 text-white">
            <span className="text-sm font-extrabold">{media}%</span>
          </ProgressRing>
        </div>
      </Card>

      <div className="mt-4 grid grid-cols-2 gap-3 sm:grid-cols-4">
        {cartoes.map((c) => (
          <Card key={c.rotulo} className="p-4 text-center">
            <span className={cn('mx-auto flex h-11 w-11 items-center justify-center rounded-2xl', c.cor)}>
              <c.icone size={20} />
            </span>
            <p className="mt-2 text-2xl font-extrabold text-slate-900">{c.valor}</p>
            <p className="text-xs font-bold text-slate-500">{c.rotulo}</p>
          </Card>
        ))}
      </div>

      <Card className="mt-4 p-5">
        <h2 className="font-extrabold text-slate-900">Por tipo de exercício</h2>
        <div className="mt-4 space-y-3">
          {Object.entries(porTipo).map(([tipo, qtd]) => {
            const Icone = tipo === 'drag_drop' ? Puzzle : tipo === 'dictation' ? Headphones : Mic;
            const max = Math.max(1, ...Object.values(porTipo));
            return (
              <div key={tipo}>
                <div className="flex items-center justify-between text-sm font-bold text-slate-700">
                  <span className="inline-flex items-center gap-2"><Icone size={16} />{getExerciseTypeLabel(tipo)}</span>
                  <span>{qtd}</span>
                </div>
                <div className="mt-1 h-2 overflow-hidden rounded-full bg-slate-100">
                  <div className="h-full rounded-full bg-blue-600" style={{ width: Math.round((qtd / max) * 100) + '%' }} />
                </div>
              </div>
            );
          })}
        </div>
      </Card>

      <Card className="mt-4 p-5">
        <h2 className="font-extrabold text-slate-900">Últimas tentativas</h2>
        <div className="mt-3 space-y-2">
          {tentados
            .slice()
            .sort((a, b) => new Date(b?.last_attempt_at ?? 0) - new Date(a?.last_attempt_at ?? 0))
            .slice(0, 8)
            .map((r) => (
              <div key={r.exercise_id} className="flex items-center justify-between rounded-xl border border-slate-200 px-3 py-2">
                <span className="text-sm text-slate-600">
                  {new Date(r.last_attempt_at).toLocaleDateString('pt-BR')} {new Date(r.last_attempt_at).toLocaleTimeString('pt-BR', { hour: '2-digit', minute: '2-digit' })}
                </span>
                <Badge className={cn(r.score >= 80 ? 'bg-emerald-50 text-emerald-700' : r.score >= 60 ? 'bg-amber-50 text-amber-700' : 'bg-rose-50 text-rose-700')}>
                  {r.score}%
                </Badge>
              </div>
            ))}
          {!tentados.length && <p className="text-sm text-slate-500">Nenhuma tentativa ainda. Comece uma lição!</p>}
        </div>
      </Card>
    </div>
  );
}