import { useEffect, useRef, useState } from 'react';
import { ArrowLeft, Mic, Send, Loader2, Volume2, Square, MessagesSquare } from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import { supabase } from '../lib/supabase.js';
import { speakEnglish } from '../lib/googleAI.js';
import { cn } from '../lib/utils.js';

const CENARIOS = [
  { id: 'cafe', titulo: 'Cafeteria', desc: 'Pedir, pagar e puxar conversa', nivel: 'a1' },
  { id: 'aeroporto', titulo: 'Aeroporto', desc: 'Check-in, portão e bagagem', nivel: 'a1' },
  { id: 'restaurante', titulo: 'Restaurante', desc: 'Pedir, reclamar e pagar', nivel: 'a2' },
  { id: 'hotel', titulo: 'Hotel', desc: 'Check-in e problemas no quarto', nivel: 'a2' },
  { id: 'medico', titulo: 'Médico', desc: 'Sintomas e consultas', nivel: 'a2' },
  { id: 'telefone', titulo: 'Telefone', desc: 'Recados e retornos', nivel: 'a2' },
  { id: 'entrevista', titulo: 'Entrevista', desc: 'Perguntas de emprego', nivel: 'b1' },
  { id: 'reuniao', titulo: 'Reunião', desc: 'Propor ideias e discordar', nivel: 'b1' },
  { id: 'negociacao', titulo: 'Negociação', desc: 'Preço, prazo e contrato', nivel: 'b2' },
  { id: 'smalltalk', titulo: 'Small talk', desc: 'Conversa informal com colegas', nivel: 'b1' }
];

async function blobToWav(blob) {
  const array = await blob.arrayBuffer();
  const ctx = new (window.AudioContext || window.webkitAudioContext)();
  const decoded = await ctx.decodeAudioData(array);
  ctx.close();

  const taxa = 16000;
  const offline = new OfflineAudioContext(1, Math.ceil(decoded.duration * taxa), taxa);
  const src = offline.createBufferSource();
  src.buffer = decoded;
  src.connect(offline.destination);
  src.start();
  const render = await offline.startRendering();
  const pcm = render.getChannelData(0);

  const buffer = new ArrayBuffer(44 + pcm.length * 2);
  const view = new DataView(buffer);
  const escreve = (off, s) => { for (let i = 0; i < s.length; i += 1) view.setUint8(off + i, s.charCodeAt(i)); };
  escreve(0, 'RIFF');
  view.setUint32(4, 36 + pcm.length * 2, true);
  escreve(8, 'WAVE');
  escreve(12, 'fmt ');
  view.setUint32(16, 16, true);
  view.setUint16(20, 1, true);
  view.setUint16(22, 1, true);
  view.setUint32(24, taxa, true);
  view.setUint32(28, taxa * 2, true);
  view.setUint16(32, 2, true);
  view.setUint16(34, 16, true);
  escreve(36, 'data');
  view.setUint32(40, pcm.length * 2, true);
  for (let i = 0; i < pcm.length; i += 1) {
    const s = Math.max(-1, Math.min(1, pcm[i]));
    view.setInt16(44 + i * 2, s < 0 ? s * 0x8000 : s * 0x7fff, true);
  }
  return new Blob([buffer], { type: 'audio/wav' });
}
function paraBase64(blob) {
  return new Promise((resolve, reject) => {
    const r = new FileReader();
    r.onload = () => resolve(String(r.result).split(',')[1]);
    r.onerror = reject;
    r.readAsDataURL(blob);
  });
}

export default function RoleplayScreen({ onBack, profile, learningState }) {
  const [cenario, setCenario] = useState(null);
  const [mensagens, setMensagens] = useState([]);
  const [texto, setTexto] = useState('');
  const [enviando, setEnviando] = useState(false);
  const [gravando, setGravando] = useState(false);
  const [erro, setErro] = useState('');
  const recorderRef = useRef(null);
  const chunksRef = useRef([]);
  const fimRef = useRef(null);

  useEffect(() => () => { try { recorderRef.current?.stream?.getTracks().forEach((t) => t.stop()); } catch { /* ignora */ } }, []);

  async function enviar(payload) {
    setEnviando(true);
    setErro('');
    const historico = mensagens.map((m) => ({ role: m.role, content: m.content }));
    try {
      const { data, error } = await supabase.functions.invoke('roleplay', {
        body: { scenario: cenario.id, level: learningState?.cefr_level ?? cenario.nivel, history: historico, ...payload }
      });
      if (error) throw new Error(error.message);
      if (data?.error) throw new Error(data.error);

      const novas = [...mensagens];
      if (data.studentText) novas.push({ role: 'user', content: data.studentText, voz: Boolean(payload.audioBase64) });
      novas.push({ role: 'assistant', content: data.reply });
      setMensagens(novas);
      speakEnglish(data.reply);
    } catch (e) {
      setErro(e?.message ?? 'Falha na conversa.');
    } finally {
      setEnviando(false);
    }
  }

  function enviarTexto(e) {
    e.preventDefault();
    const t = texto.trim();
    if (!t || enviando) return;
    setTexto('');
    setMensagens((m) => [...m, { role: 'user', content: t }]);
    enviar({ message: t });
  }

  async function iniciarGravacao() {
    setErro('');
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      const rec = new MediaRecorder(stream);
      chunksRef.current = [];
      rec.ondataavailable = (e) => chunksRef.current.push(e.data);
      rec.start();
      recorderRef.current = rec;
      setGravando(true);
    } catch {
      setErro('Permita o microfone para falar.');
    }
  }

  async function pararGravacao() {
    const rec = recorderRef.current;
    if (!rec) return;
    const blob = await new Promise((resolve) => {
      rec.onstop = () => resolve(new Blob(chunksRef.current, { type: rec.mimeType }));
      rec.stop();
    });
    rec.stream.getTracks().forEach((t) => t.stop());
    recorderRef.current = null;
    setGravando(false);

    setEnviando(true);
    try {
      const wav = await blobToWav(blob);
      const b64 = await paraBase64(wav);
      await enviar({ audioBase64: b64, mime: 'audio/wav' });
    } catch (e) {
      setErro('Falha ao processar o audio.');
      setEnviando(false);
    }
  }

  if (!cenario) {
    return (
      <div className="mx-auto max-w-3xl">
        <Button variant="ghost" size="sm" onClick={onBack}><ArrowLeft size={16} />Voltar ao início</Button>
        <Card className="app-hero mt-4 border-0 p-5 text-white">
          <h1 className="flex items-center gap-2 text-xl font-extrabold"><MessagesSquare size={22} />Conversação com IA</h1>
          <p className="mt-1 text-sm text-blue-100">Escolha um cenário. A IA faz o interlocutor; você responde falando ou digitando.</p>
        </Card>
        <div className="mt-4 grid gap-3 sm:grid-cols-2">
          {CENARIOS.map((c) => (
            <Card key={c.id} className="app-card-hover p-4">
              <button className="w-full text-left" onClick={() => { setCenario(c); setMensagens([]); }}>
                <Badge className="bg-blue-50 text-blue-700 uppercase">{c.nivel}</Badge>
                <p className="mt-2 text-base font-extrabold text-slate-900">{c.titulo}</p>
                <p className="text-sm text-slate-500">{c.desc}</p>
              </button>
            </Card>
          ))}
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto flex max-w-3xl flex-col" style={{ minHeight: '70vh' }}>
      <div className="flex items-center justify-between">
        <Button variant="ghost" size="sm" onClick={() => setCenario(null)}><ArrowLeft size={16} />Cenários</Button>
        <Badge className="bg-blue-50 text-blue-700">{cenario.titulo}</Badge>
      </div>

      <div className="mt-4 flex-1 space-y-3 overflow-y-auto pb-4">
        {!mensagens.length && (
          <Alert variant="info">Comece você: cumprimente ou peça algo, como faria na vida real.</Alert>
        )}
        {mensagens.map((m, i) => (
          <div key={i} className={cn('flex', m.role === 'user' ? 'justify-end' : 'justify-start')}>
            <div className={cn('max-w-[85%] rounded-2xl px-4 py-3', m.role === 'user' ? 'bg-blue-600 text-white' : 'bg-white text-slate-800 border border-slate-200')}>
              <p className="text-sm leading-6">{m.content}</p>
              {m.role === 'assistant' && (
                <button onClick={() => speakEnglish(m.content)} className="mt-1 inline-flex items-center gap-1 text-xs font-bold text-blue-600">
                  <Volume2 size={14} />Ouvir
                </button>
              )}
              {m.voz && <p className="mt-1 text-[10px] opacity-70">enviado por voz</p>}
            </div>
          </div>
        ))}
        {enviando && <p className="flex items-center gap-2 text-sm text-slate-500"><Loader2 size={16} className="animate-spin" />pensando...</p>}
      </div>

      {erro && <Alert variant="error" className="mb-3">{erro}</Alert>}

      <form onSubmit={enviarTexto} className="flex items-center gap-2">
        <input
          value={texto}
          onChange={(e) => setTexto(e.target.value)}
          placeholder="Digite em ingles..."
          className="w-full rounded-2xl border border-slate-300 bg-white px-4 py-3 text-sm outline-none focus:border-blue-500"
        />
        <Button type="submit" disabled={enviando || !texto.trim()}><Send size={18} /></Button>
        {gravando ? (
          <Button type="button" variant="danger" onClick={pararGravacao}><Square size={18} /></Button>
        ) : (
          <Button type="button" variant="outline" disabled={enviando} onClick={iniciarGravacao}><Mic size={18} /></Button>
        )}
      </form>
      <p className="mt-2 text-center text-xs text-slate-500">Toque no microfone, fale e toque no quadrado para enviar.</p>
    </div>
  );
}