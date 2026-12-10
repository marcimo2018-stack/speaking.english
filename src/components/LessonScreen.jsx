import { useState } from 'react';
import {
  ArrowLeft, Play, CheckCircle2, Circle, Puzzle, Headphones, Mic,
  Target, BookOpen, Layers, PenLine, GraduationCap
} from 'lucide-react';
import { Button, Card, Badge, ProgressRing, Alert } from './ui.jsx';
import { getExerciseTypeLabel, getLessonProgress, cn, isLessonMastered } from '../lib/utils.js';
import AulaRica from './AulaRica.jsx';

const typeIcons = { drag_drop: Puzzle, dictation: Headphones, pronunciation: Mic };
const typeTones = {
  drag_drop: 'bg-blue-50 text-blue-600',
  dictation: 'bg-violet-50 text-violet-600',
  pronunciation: 'bg-rose-50 text-rose-600'
};

export default function LessonScreen({ lesson, progressMap, onBack, onStartExercise }) {
  const temAula = Boolean(lesson.teach_content);
  const [aba, setAba] = useState('aprender');
  const [liberado, setLiberado] = useState(!temAula);

  const progresso = getLessonProgress(lesson, progressMap);
  const dominada = isLessonMastered(lesson, progressMap);
  const primeiroPendente = lesson.exercises.findIndex((e) => !progressMap[e.id]?.completed);
  const indiceInicial = primeiroPendente === -1 ? 0 : primeiroPendente;

  function concluirLeitura() {
    setLiberado(true);
    setAba('praticar');
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }

  return (
    <div className="mx-auto max-w-3xl">
      <Button variant="ghost" size="sm" onClick={onBack}>
        <ArrowLeft size={16} />
        Voltar ao início
      </Button>

      <Card className="app-hero animate-fade-in-up mt-4 border-0 p-5 text-white">
        <div className="flex items-center justify-between gap-4">
          <div className="min-w-0">
            <div className="flex items-center gap-2">
              <Badge className="bg-white/15 text-white">Lição {lesson.position}</Badge>
              {lesson.cefr_level && <Badge className="bg-white/15 text-white uppercase">{lesson.cefr_level}</Badge>}
              {dominada && <CheckCircle2 size={18} className="text-emerald-300" />}
            </div>
            <h1 className="mt-3 text-2xl font-extrabold">{lesson.title}</h1>
            <p className="mt-2 text-sm leading-6 text-blue-100">{lesson.explanation_pt || lesson.description}</p>
          </div>
          <ProgressRing value={progresso.percent} size={72} stroke={8} className="shrink-0 text-white">
            <span className="text-sm font-extrabold">{progresso.percent}%</span>
          </ProgressRing>
        </div>

        {lesson.can_do && (
          <div className="mt-4 flex items-start gap-2 rounded-2xl bg-white/10 px-4 py-3 text-sm text-blue-50 backdrop-blur">
            <Target size={16} className="mt-0.5 shrink-0" />
            <span>Ao final você consegue: {lesson.can_do}</span>
          </div>
        )}
      </Card>

      <div className="mt-4 grid grid-cols-2 gap-2 rounded-2xl bg-slate-100 p-1">
        <button
          onClick={() => setAba('aprender')}
          className={cn(
            'flex items-center justify-center gap-2 rounded-xl px-3 py-3 text-sm font-extrabold transition',
            aba === 'aprender' ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-500'
          )}
        >
          <GraduationCap size={18} />
          Aprender
        </button>
        <button
          onClick={() => setAba('praticar')}
          className={cn(
            'flex items-center justify-center gap-2 rounded-xl px-3 py-3 text-sm font-extrabold transition',
            aba === 'praticar' ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-500',
          )}
        >
          <PenLine size={18} />
          Praticar
        </button>
      </div>

      {aba === 'aprender' && (
        <div className="animate-fade-in-up">
          {lesson.input_content && (
            <Card className="mt-4 p-5">
              <div className="flex items-center gap-2">
                <BookOpen size={20} className="text-blue-600" />
                <h3 className="aula-sub">Leia e ouça a situação</h3>
              </div>
              <p className="aula mt-3">{lesson.input_content}</p>
            </Card>
          )}

          {temAula ? (
            <AulaRica conteudo={lesson.teach_content} onConcluir={concluirLeitura} />
          ) : (
            <>
              {lesson.structure_content && (
                <Card className="mt-4 p-5">
                  <div className="flex items-center gap-2">
                    <Layers size={20} className="text-violet-600" />
                    <h3 className="aula-sub">Estrutura</h3>
                  </div>
                  <p className="aula mt-3">{lesson.structure_content}</p>
                </Card>
              )}
              <Alert variant="warning" className="mt-4">
                Esta lição ainda tem conteúdo resumido. A aula completa está sendo produzida.
              </Alert>
              <Button className="mt-4 w-full" onClick={concluirLeitura}>
                Li o resumo. Quero praticar.
              </Button>
            </>
          )}
        </div>
      )}

      {aba === 'praticar' && (
        <div className="animate-fade-in-up">
          {!liberado ? (
            <>
            <Alert variant="info" className="mt-4">
              Recomendamos ler a aula antes de praticar. Assim você treina o que acabou de estudar.
            </Alert>
            <div className="mt-3 flex flex-col gap-2 sm:flex-row">
              <Button variant="outline" onClick={() => setAba('aprender')}>
                Ler a aula primeiro
              </Button>
              <Button onClick={() => setLiberado(true)}>
                Praticar mesmo assim
              </Button>
            </div>
            </>
          ) : (
            <>
              <Card className="mt-4 p-4">
                <div className="flex items-center justify-between gap-3">
                  <div>
                    <p className="aula-sub">Prática ativa</p>
                    <p className="text-sm text-slate-500">
                      {progresso.completed}/{progresso.total} exercícios · domínio exige média 80%
                    </p>
                  </div>
                  <Button onClick={() => { console.log("CLIQUE comecar", indiceInicial, typeof onStartExercise); if (typeof onStartExercise === "function") onStartExercise(indiceInicial); else window.alert("Handler de exercicio ausente"); }}>
                    <Play size={18} />
                    {progresso.completed > 0 ? 'Continuar' : 'Começar'}
                  </Button>
                </div>
              </Card>

              <div className="mt-4 space-y-3">
                {lesson.exercises.map((exercise, index) => {
                  const p = progressMap[exercise.id];
                  const Icone = typeIcons[exercise.type] ?? Puzzle;

                  return (
                    <Card key={exercise.id} className="app-card-hover p-4">
                      <div className="flex items-center justify-between gap-3">
                        <div className="flex items-start gap-3">
                          <span className={cn('mt-1 flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl', typeTones[exercise.type] ?? typeTones.drag_drop)}>
                            <Icone size={20} />
                          </span>
                          <div>
                            <Badge>{getExerciseTypeLabel(exercise.type)}</Badge>
                            <h2 className="mt-2 font-bold text-slate-900">{exercise.title}</h2>
                            <div className="mt-2 flex items-center gap-2 text-xs font-bold text-slate-500">
                              {p?.completed ? (
                                <span className="inline-flex items-center gap-1 text-emerald-600"><CheckCircle2 size={14} />Concluído</span>
                              ) : (
                                <span className="inline-flex items-center gap-1"><Circle size={14} />Pendente</span>
                              )}
                              {typeof p?.score === 'number' && <span>· {p.score}%</span>}
                            </div>
                          </div>
                        </div>
                        <Button variant="outline" size="sm" onClick={() => onStartExercise(index)}>Abrir</Button>
                      </div>
                    </Card>
                  );
                })}
              </div>
            </>
          )}
        </div>
      )}
    </div>
  );
}