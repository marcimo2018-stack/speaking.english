import { useEffect, useMemo, useRef, useState } from 'react';
import {
  ArrowLeft,
  Send,
  Loader2,
  Sparkles,
  Bot,
  User,
  AlertTriangle
} from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import { askTutor } from '../lib/tutor.js';
import { computeStats, computeTypeStats } from '../lib/utils.js';

const QUICK_PROMPTS = [
  'Explique a lição atual de forma simples.',
  'Gere um desafio de tradução do meu nível.',
  'Faça um roleplay de apresentação comigo.',
  'Corrija esta frase: I am happy.'
];

function historyKey(profileId) {
  return 'english_ai_tutor_history_' + profileId;
}

function loadHistory(profileId) {
  try {
    const raw = window.localStorage.getItem(historyKey(profileId));
    return raw ? JSON.parse(raw) : [];
  } catch {
    return [];
  }
}

function saveHistory(profileId, messages) {
  try {
    window.localStorage.setItem(historyKey(profileId), JSON.stringify(messages.slice(-30)));
  } catch {
    // ignora
  }
}

export default function TutorScreen({
  profile,
  learningState,
  modules,
  progressMap,
  currentLesson,
  onBack
}) {
  const [messages, setMessages] = useState(() => loadHistory(profile?.id));
  const [input, setInput] = useState('');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');
  const bottomRef = useRef(null);

  const stats = useMemo(() => computeStats(progressMap, modules), [progressMap, modules]);
  const typeStats = useMemo(() => computeTypeStats(modules, progressMap), [modules, progressMap]);

  useEffect(() => {
    bottomRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [messages, loading]);

  if (profile?.is_guest) {
    return (
      <div className="mx-auto max-w-2xl">
        <Button variant="ghost" size="sm" onClick={onBack}>
          <ArrowLeft size={16} />
          Voltar
        </Button>

        <Card className="mt-4 p-6 text-center">
          <span className="mx-auto flex h-14 w-14 items-center justify-center rounded-2xl bg-amber-50 text-amber-600">
            <AlertTriangle size={26} />
          </span>
          <h1 className="mt-4 text-xl font-extrabold text-slate-900">
            Tutor IA disponível com login
          </h1>
          <p className="mt-2 text-sm text-slate-600">
            Para usar o tutor conversacional com segurança e controle de custo,
            entre com sua conta de e-mail e senha.
          </p>
          <Button className="mt-6 w-full" onClick={onBack}>
            Voltar ao início
          </Button>
        </Card>
      </div>
    );
  }

  async function sendMessage(text) {
    const content = String(text ?? '').trim();
    if (!content || loading) return;

    setError('');
    setInput('');

    const nextMessages = [...messages, { role: 'user', content }];
    setMessages(nextMessages);
    saveHistory(profile.id, nextMessages);
    setLoading(true);

    try {
      const weakPoints = typeStats
        .filter((item) => item.attempted > 0 && item.average < 80)
        .map((item) => ({ skill: item.label, average: item.average }));

      const context = {
        cefrLevel: learningState?.cefr_level ?? 'a1',
        studentName: profile?.name,
        currentLesson: currentLesson
          ? {
              title: currentLesson.title,
              description: currentLesson.description,
              canDo: currentLesson.can_do,
              explanation: currentLesson.explanation_pt
            }
          : null,
        progress: {
          xp: stats.xp,
          level: stats.level,
          streak: stats.streak,
          completedCount: stats.completedCount
        },
        weakPoints
      };

      const reply = await askTutor({
        message: content,
        context,
        history: nextMessages.slice(-10)
      });

      console.log('TUTOR reply:', JSON.stringify(reply));
      if (!reply) setError('A IA retornou resposta vazia. Veja o console.');
      const updated = [...nextMessages, { role: 'assistant', content: reply || '(resposta vazia)' }];
      setMessages(updated);
      saveHistory(profile.id, updated);
    } catch (sendError) {
      console.log('TUTOR erro:', sendError);
      setError(sendError?.message ?? 'Erro ao falar com o tutor.');
    } finally {
      setLoading(false);
    }
  }

  function clearChat() {
    setMessages([]);
    saveHistory(profile.id, []);
    setError('');
  }

  return (
    <div className="mx-auto max-w-3xl">
      <div className="flex items-center justify-between gap-3">
        <Button variant="ghost" size="sm" onClick={onBack}>
          <ArrowLeft size={16} />
          Voltar
        </Button>
        <Button variant="ghost" size="sm" onClick={clearChat}>
          Limpar conversa
        </Button>
      </div>

      <Card className="app-hero mt-4 border-0 p-5 text-white">
        <div className="flex items-center gap-3">
          <span className="flex h-12 w-12 items-center justify-center rounded-2xl bg-white/15">
            <Sparkles size={22} />
          </span>
          <div>
            <h1 className="text-xl font-extrabold">Tutor IA</h1>
            <p className="text-sm text-blue-100">
              Nível {String(learningState?.cefr_level ?? 'a1').toUpperCase()}
              {currentLesson ? ' · ' + currentLesson.title : ''}
            </p>
          </div>
        </div>
      </Card>

      {error && <Alert variant="error" className="mt-4">{error}</Alert>}

      <Card className="mt-4 p-4">
        <div className="max-h-[50vh] space-y-3 overflow-y-auto pr-1">
          {messages.length === 0 && (
            <div className="py-6 text-center">
              <Bot size={32} className="mx-auto text-slate-300" />
              <p className="mt-3 text-sm font-semibold text-slate-500">
                Comece com uma pergunta ou use um dos atalhos abaixo.
              </p>
            </div>
          )}

          {messages.map((message, index) => (
            <div
              key={index}
              className={
                'flex gap-2 ' + (message.role === 'user' ? 'justify-end' : 'justify-start')
              }
            >
              {message.role === 'assistant' && (
                <span className="mt-1 flex h-8 w-8 shrink-0 items-center justify-center rounded-xl bg-violet-50 text-violet-600">
                  <Bot size={16} />
                </span>
              )}

              <div
                className={
                  'max-w-[85%] whitespace-pre-line rounded-2xl px-4 py-3 text-sm leading-6 ' +
                  (message.role === 'user'
                    ? 'bg-blue-600 text-white'
                    : 'bg-slate-100 text-slate-800')
                }
              >
                {message.content}
              </div>

              {message.role === 'user' && (
                <span className="mt-1 flex h-8 w-8 shrink-0 items-center justify-center rounded-xl bg-blue-50 text-blue-600">
                  <User size={16} />
                </span>
              )}
            </div>
          ))}

          {loading && (
            <div className="flex items-center gap-2 text-slate-500">
              <Loader2 size={16} className="animate-spin" />
              <span className="text-sm font-semibold">Tutor pensando...</span>
            </div>
          )}

          <div ref={bottomRef} />
        </div>

        <div className="mt-4 flex flex-wrap gap-2">
          {QUICK_PROMPTS.map((prompt) => (
            <button
              key={prompt}
              onClick={() => sendMessage(prompt)}
              disabled={loading}
              className="rounded-full border border-slate-200 bg-white px-3 py-1.5 text-xs font-semibold text-slate-600 transition hover:bg-slate-50 disabled:opacity-50"
            >
              {prompt}
            </button>
          ))}
        </div>

        <div className="mt-3 flex gap-2">
          <textarea
            value={input}
            onChange={(event) => setInput(event.target.value)}
            rows={2}
            placeholder="Escreva sua pergunta em português ou inglês..."
            className="flex-1 rounded-2xl border border-slate-300 bg-white p-3 text-sm text-slate-900 outline-none transition focus:border-blue-500 focus:ring-2 focus:ring-blue-200"
          />
          <Button onClick={() => sendMessage(input)} disabled={loading || !input.trim()}>
            {loading ? <Loader2 size={18} className="animate-spin" /> : <Send size={18} />}
          </Button>
        </div>
      </Card>
    </div>
  );
}
