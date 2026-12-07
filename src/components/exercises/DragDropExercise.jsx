import { useEffect, useMemo, useState } from 'react';
import {
  DndContext,
  PointerSensor,
  useSensor,
  useSensors,
  closestCenter,
  useDroppable
} from '@dnd-kit/core';
import {
  SortableContext,
  arrayMove,
  rectSortingStrategy,
  useSortable
} from '@dnd-kit/sortable';
import { CSS } from '@dnd-kit/utilities';
import { Check, RotateCcw, ArrowRight } from 'lucide-react';
import { Button, Card, Badge } from '../ui.jsx';
import {
  cn,
  normalizeWord,
  textToWords,
  shuffle,
  clampScore,
  playResultSound
} from '../../lib/utils.js';

function SortableChip({ item, tone, onClick }) {
  const {
    attributes,
    listeners,
    setNodeRef,
    transform,
    transition,
    isDragging
  } = useSortable({ id: item.id });

  const style = {
    transform: transform ? CSS.Transform.toString(transform) : undefined,
    transition
  };

  const toneClasses = {
    default: 'bg-white border-slate-300 text-slate-800',
    correct: 'bg-emerald-100 border-emerald-400 text-emerald-900',
    wrong: 'bg-rose-100 border-rose-400 text-rose-900'
  };

  return (
    <button
      ref={setNodeRef}
      style={style}
      {...attributes}
      {...listeners}
      onClick={onClick}
      className={cn(
        'touch-none select-none rounded-xl border px-3 py-2 text-base font-semibold shadow-sm transition',
        toneClasses[tone] ?? toneClasses.default,
        isDragging && 'z-10 scale-105 opacity-80'
      )}
    >
      {item.word}
    </button>
  );
}

function DroppableArea({ id, children }) {
  const { setNodeRef, isOver } = useDroppable({ id });

  return (
    <div
      ref={setNodeRef}
      className={cn(
        'min-h-16 rounded-2xl border-2 border-dashed p-3 transition',
        isOver ? 'border-blue-400 bg-blue-50' : 'border-slate-200 bg-slate-50'
      )}
    >
      {children}
    </div>
  );
}

export default function DragDropExercise({ exercise, onFinish }) {
  const data = exercise.data ?? {};

  const expectedWords = useMemo(() => {
    if (Array.isArray(data.answerWords) && data.answerWords.length) {
      return data.answerWords.map(normalizeWord);
    }

    return textToWords(data.answer);
  }, [exercise.id]);

  function buildItems() {
    const source =
      Array.isArray(data.wordBank) && data.wordBank.length
        ? data.wordBank
        : Array.isArray(data.answerWords)
          ? data.answerWords
          : [];

    return shuffle(
      source.map((word, index) => ({
        id: `${exercise.id}-${index}-${word}-${Math.random().toString(16).slice(2)}`,
        word
      }))
    );
  }

  const [bank, setBank] = useState([]);
  const [answer, setAnswer] = useState([]);
  const [status, setStatus] = useState('idle');
  const [score, setScore] = useState(0);
  const [completed, setCompleted] = useState(false);

  const sensors = useSensors(
    useSensor(PointerSensor, {
      activationConstraint: {
        distance: 6
      }
    })
  );

  useEffect(() => {
    setBank(buildItems());
    setAnswer([]);
    setStatus('idle');
    setScore(0);
    setCompleted(false);
  }, [exercise.id]);

  function findContainer(id) {
    if (id === 'bank' || id === 'answer') return id;
    if (bank.some((item) => item.id === id)) return 'bank';
    if (answer.some((item) => item.id === id)) return 'answer';
    return null;
  }

  function moveItemToContainer(id, from, to) {
    const source = from === 'bank' ? bank : answer;
    const item = source.find((entry) => entry.id === id);

    if (!item) return;

    if (from === 'bank') {
      setBank((current) => current.filter((entry) => entry.id !== id));
      setAnswer((current) => [...current, item]);
    } else {
      setAnswer((current) => current.filter((entry) => entry.id !== id));
      setBank((current) => [...current, item]);
    }

    setStatus('idle');
  }

  function handleDragEnd(event) {
    const { active, over } = event;

    if (!over) return;

    const activeContainer = findContainer(active.id);
    const overContainer = findContainer(over.id);

    if (!activeContainer || !overContainer) return;

    if (activeContainer === overContainer) {
      const items = activeContainer === 'bank' ? bank : answer;
      const oldIndex = items.findIndex((item) => item.id === active.id);
      const newIndex = items.findIndex((item) => item.id === over.id);

      if (oldIndex === -1 || newIndex === -1 || oldIndex === newIndex) return;

      if (activeContainer === 'bank') {
        setBank(arrayMove(items, oldIndex, newIndex));
      } else {
        setAnswer(arrayMove(items, oldIndex, newIndex));
      }

      setStatus('idle');
      return;
    }

    const sourceItems = activeContainer === 'bank' ? bank : answer;
    const targetItems = activeContainer === 'bank' ? answer : bank;

    const activeIndex = sourceItems.findIndex((item) => item.id === active.id);
    if (activeIndex === -1) return;

    const activeItem = sourceItems[activeIndex];

    let overIndex = targetItems.findIndex((item) => item.id === over.id);
    if (overIndex === -1) overIndex = targetItems.length;

    const nextSource = [...sourceItems];
    nextSource.splice(activeIndex, 1);

    const nextTarget = [...targetItems];
    nextTarget.splice(overIndex, 0, activeItem);

    if (activeContainer === 'bank') {
      setBank(nextSource);
      setAnswer(nextTarget);
    } else {
      setAnswer(nextSource);
      setBank(nextTarget);
    }

    setStatus('idle');
  }

  function checkAnswer() {
    const currentWords = answer.map((item) => normalizeWord(item.word));

    let correctCount = 0;

    expectedWords.forEach((word, index) => {
      if (currentWords[index] === word) {
        correctCount += 1;
      }
    });

    const lengthPenalty = Math.abs(currentWords.length - expectedWords.length) * 5;
    const baseScore = expectedWords.length
      ? (correctCount / expectedWords.length) * 100
      : 0;

    const nextScore = clampScore(Math.round(baseScore - lengthPenalty));
    const isCorrect =
      expectedWords.length > 0 &&
      currentWords.length === expectedWords.length &&
      correctCount === expectedWords.length;

    setScore(nextScore);
    setCompleted(isCorrect);
    setStatus('checked');
    playResultSound(isCorrect);
  }

  function resetExercise() {
    setBank(buildItems());
    setAnswer([]);
    setStatus('idle');
    setScore(0);
    setCompleted(false);
  }

  function getAnswerTone(item, index) {
    if (status !== 'checked') return 'default';
    return normalizeWord(item.word) === expectedWords[index] ? 'correct' : 'wrong';
  }

  return (
    <Card className="p-5">
      <Badge>Tradução</Badge>
      <p className="mt-3 text-2xl font-extrabold text-slate-900">{data.prompt}</p>
      <p className="mt-1 text-sm text-slate-500">
        Monte a frase em inglês arrastando ou tocando nas palavras.
      </p>

      <DndContext
        sensors={sensors}
        collisionDetection={closestCenter}
        onDragEnd={handleDragEnd}
      >
        <div className="mt-5 space-y-4">
          <div>
            <p className="mb-2 text-sm font-bold text-slate-700">Sua resposta</p>
            <DroppableArea id="answer">
              <SortableContext
                items={answer.map((item) => item.id)}
                strategy={rectSortingStrategy}
              >
                <div className="flex min-h-14 flex-wrap gap-2">
                  {answer.map((item, index) => (
                    <SortableChip
                      key={item.id}
                      item={item}
                      tone={getAnswerTone(item, index)}
                      onClick={() => moveItemToContainer(item.id, 'answer', 'bank')}
                    />
                  ))}

                  {answer.length === 0 && (
                    <p className="text-sm text-slate-400">
                      Toque ou arraste palavras para cá.
                    </p>
                  )}
                </div>
              </SortableContext>
            </DroppableArea>
          </div>

          <div>
            <p className="mb-2 text-sm font-bold text-slate-700">Palavras disponíveis</p>
            <DroppableArea id="bank">
              <SortableContext
                items={bank.map((item) => item.id)}
                strategy={rectSortingStrategy}
              >
                <div className="flex min-h-14 flex-wrap gap-2">
                  {bank.map((item) => (
                    <SortableChip
                      key={item.id}
                      item={item}
                      tone="default"
                      onClick={() => moveItemToContainer(item.id, 'bank', 'answer')}
                    />
                  ))}

                  {bank.length === 0 && (
                    <p className="text-sm text-slate-400">Nenhuma palavra restante.</p>
                  )}
                </div>
              </SortableContext>
            </DroppableArea>
          </div>
        </div>
      </DndContext>

      {status === 'checked' && (
        <div className="mt-5 rounded-2xl bg-slate-50 px-4 py-3">
          <p className="text-sm font-bold text-slate-700">Pontuação: {score}%</p>
          <p className="mt-1 text-sm text-slate-500">
            Resposta esperada: {data.answer}
          </p>
        </div>
      )}

      <div className="mt-6 flex flex-col gap-3 sm:flex-row">
        <Button variant="outline" onClick={resetExercise}>
          <RotateCcw size={18} />
          Reiniciar
        </Button>

        <Button variant="success" onClick={checkAnswer} disabled={!answer.length}>
          <Check size={18} />
          Verificar
        </Button>

        <Button
          onClick={() =>
            onFinish(score, completed, {
              answer: answer.map((item) => item.word),
              expected: data.answer ?? ''
            })
          }
          disabled={status !== 'checked'}
        >
          Continuar
          <ArrowRight size={18} />
        </Button>
      </div>
    </Card>
  );
}
