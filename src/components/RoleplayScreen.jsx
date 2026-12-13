import { useEffect, useRef, useState } from 'react';
import { ArrowLeft, Mic, Send, Loader2, Volume2, Square, MessagesSquare, BookOpen, GraduationCap } from 'lucide-react';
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

const FRASES = {
  cafe: [
    { en: "Hi! Can I get a coffee, please?", pt: 'Oi! Me vê um café, por favor?' },
    { en: "To go, please.", pt: 'Pra viagem, por favor.' },
    { en: "How much is it?", pt: 'Quanto é?' },
    { en: "Here you go. Thanks!", pt: 'Aqui está. Obrigado!' },
    { en: "Could I have the receipt?", pt: 'Me dá o recibo?' },
    { en: "That's all, thanks. Have a good one!", pt: 'Só isso, obrigado. Tenha um bom dia!' }
  ],
  aeroporto: [
    { en: "Hi, I'd like to check in.", pt: 'Oi, quero fazer o check-in.' },
    { en: "Here's my passport.", pt: 'Aqui está meu passaporte.' },
    { en: "I have one bag to check.", pt: 'Tenho uma mala para despachar.' },
    { en: "Where's the gate?", pt: 'Onde fica o portão?' },
    { en: "Is the flight on time?", pt: 'O voo está no horário?' },
    { en: "Thanks for your help.", pt: 'Obrigado pela ajuda.' }
  ],
  restaurante: [
    { en: "A table for two, please.", pt: 'Mesa para dois, por favor.' },
    { en: "Could I see the menu?", pt: 'Posso ver o cardápio?' },
    { en: "I'll have the chicken.", pt: 'Vou querer o frango.' },
    { en: "Excuse me, this isn't what I ordered.", pt: 'Com licença, não foi isso que pedi.' },
    { en: "Could we get the bill, please?", pt: 'Traz a conta, por favor?' },
    { en: "Everything was great, thanks.", pt: 'Tudo estava ótimo, obrigado.' }
  ],
  hotel: [
    { en: "Hi, I have a reservation.", pt: 'Oi, tenho uma reserva.' },
    { en: "What time is checkout?", pt: 'Que horas é o checkout?' },
    { en: "Is breakfast included?", pt: 'O café está incluso?' },
    { en: "The air conditioning isn't working.", pt: 'O ar condicionado não funciona.' },
    { en: "Could I change rooms?", pt: 'Posso trocar de quarto?' },
    { en: "Thanks, I appreciate it.", pt: 'Obrigado, agradeço.' }
  ],
  medico: [
    { en: "I'd like to see a doctor.", pt: 'Quero consultar um médico.' },
    { en: "I have a headache and a fever.", pt: 'Tenho dor de cabeça e febre.' },
    { en: "It hurts here.", pt: 'Dói aqui.' },
    { en: "I'm allergic to penicillin.", pt: 'Sou alérgico a penicilina.' },
    { en: "How often should I take it?", pt: 'De quanto em quanto tempo tomo?' },
    { en: "Thank you, doctor.", pt: 'Obrigado, doutor.' }
  ],
  telefone: [
    { en: "Hey, it's me. Can you talk?", pt: 'Ei, sou eu. Pode falar?' },
    { en: "Sorry, I missed your call.", pt: 'Desculpa, perdi sua ligação.' },
    { en: "I'll call you back in five.", pt: 'Te ligo de volta em cinco.' },
    { en: "Hold on a sec.", pt: 'Espera um segundo.' },
    { en: "Text me when you're close.", pt: 'Me manda mensagem quando estiver perto.' },
    { en: "See you in a bit.", pt: 'Te vejo em pouco.' }
  ],
  entrevista: [
    { en: "Thanks for having me.", pt: 'Obrigado por me receber.' },
    { en: "I've worked in sales for five years.", pt: 'Trabalho com vendas há cinco anos.' },
    { en: "I'm good at solving problems.", pt: 'Sou bom em resolver problemas.' },
    { en: "I'd love to learn more about the role.", pt: 'Adoraria saber mais sobre a vaga.' },
    { en: "What are the next steps?", pt: 'Quais são os próximos passos?' },
    { en: "I really appreciate your time.", pt: 'Agradeço muito seu tempo.' }
  ],
  reuniao: [
    { en: "Can I add something here?", pt: 'Posso acrescentar algo?' },
    { en: "I see your point, but I disagree.", pt: 'Entendo seu ponto, mas discordo.' },
    { en: "What if we tried a different approach?", pt: 'E se tentássemos outra abordagem?' },
    { en: "Let's focus on the deadline.", pt: 'Vamos focar no prazo.' },
    { en: "I'll take care of that.", pt: 'Eu cuido disso.' },
    { en: "Let's recap the action items.", pt: 'Vamos recapitular as tarefas.' }
  ],
  negociacao: [
    { en: "We're looking for a better price.", pt: 'Buscamos um preço melhor.' },
    { en: "Could you meet us halfway?", pt: 'Pode encontrar um meio-termo?' },
    { en: "That works for us.", pt: 'Isso funciona para nós.' },
    { en: "We'd need a longer deadline.", pt: 'Precisaríamos de um prazo maior.' },
    { en: "Let's put that in writing.", pt: 'Vamos colocar isso por escrito.' },
    { en: "Deal. Thanks for the partnership.", pt: 'Fechado. Obrigado pela parceria.' }
  ],
  smalltalk: [
    { en: "Hey, how's it going?", pt: 'Ei, como vão as coisas?' },
    { en: "Pretty good, thanks. And you?", pt: 'Tudo bem, obrigado. E você?' },
    { en: "Did you do anything fun this weekend?", pt: 'Fez algo divertido no fim de semana?' },
    { en: "I'm gonna grab lunch. Wanna come?", pt: 'Vou almoçar. Quer vir?' },
    { en: "How's the project going?", pt: 'Como vai o projeto?' },
    { en: "Alright, I gotta run. See you!", pt: 'Bom, tenho que ir. Até mais!' }
  ]
};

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
  escreve(0, 'RIFF'); view.setUint32(4, 36 + pcm.length * 2, true); escreve(8, 'WAVE'); escreve(12, 'fmt ');
  view.setUint32(16, 16, true); view.setUint16(20, 1, true); view.setUint16(22, 1, true);
  view.setUint32(24, taxa, true); view.setUint32(28, taxa * 2, true); view.setUint16(32, 2, true); view.setUint16(34, 16, true);
  escreve(36, 'data'); view.setUint32(40, pcm.length * 2, true);
  for (let i = 0; i < pcm.length; i += 1) { const s = Math.max(-1, Math.min(1, pcm[i])); view.setInt16(44 + i * 2, s < 0 ? s * 0x8000 : s * 0x7fff, true); }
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
  const [fase, setFase] = useState('aprender');
  const [mensagens, setMensagens] = useState([]);
  const [texto, setTexto] = useState('');
  const [alvo, setAlvo] = useState(null);
  const [usadas, setUsadas] = useState([]);
  const [enviando, setEnviando] = useState(false);
  const [gravando, setGravando] = useState(false);
  const [erro, setErro] = useState('');
  const recorderRef = useRef(null);
  const chunksRef = useRef([]);

  const banco = FRASES[cenario?.id] ?? [];
  const sugestoes = banco.filter((f) => !usadas.includes(f.en)).slice(0, 3);

  useEffect(() => () => { try { recorderRef.current?.stream?.getTracks().forEach((t) => t.stop()); } catch { /* ignora */ } }, []);

  async function enviar(payload, fraseUsada) {
    setEnviando(true); setErro('');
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
      if (fraseUsada) setUsadas((u) => [...u, fraseUsada]);
      setAlvo(null);
      speakEnglish(data.reply);
    } catch (e) { setErro(e?.message ?? 'Falha na conversa.'); }
    finally { setEnviando(false); }
  }

  function enviarTexto(e) {
    e.preventDefault();
    const t = texto.trim();
    if (!t || enviando) return;
    setTexto('');
    setMensagens((m) => [...m, { role: 'user', content: t }]);
    enviar({ message: t });
  }

  function usarSugestao(f) {
    setMensagens((m) => [...m, { role: 'user', content: f.en }]);
    enviar({ message: f.en }, f.en);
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
    } catch { setErro('Permita o microfone para falar.'); }
  }

  async function pararGravacao() {
    const rec = recorderRef.current;
    if (!rec) return;
    const blob = await new Promise((resolve) => { rec.onstop = () => resolve(new Blob(chunksRef.current, { type: rec.mimeType })); rec.stop(); });
    rec.stream.getTracks().forEach((t) => t.stop());
    recorderRef.current = null;
    setGravando(false);
    setEnviando(true);
    try {
      const wav = await blobToWav(blob);
      const b64 = await paraBase64(wav);
      await enviar({ audioBase64: b64, mime: 'audio/wav' }, alvo?.en);
    } catch { setErro('Falha ao processar o audio.'); setEnviando(false); }
  }

  if (!cenario) {
    return (
      <div className="mx-auto max-w-3xl">
        <Button variant="ghost" size="sm" onClick={onBack}><ArrowLeft size={16} />Voltar ao início</Button>
        <Card className="app-hero mt-4 border-0 p-5 text-white">
          <h1 className="flex items-center gap-2 text-xl font-extrabold"><MessagesSquare size={22} />Conversação com IA</h1>
          <p className="mt-1 text-sm text-blue-100">Primeiro o site ensina as frases. Depois você pratica guiado. Só então conversa livre.</p>
        </Card>
        <div className="mt-4 grid gap-3 sm:grid-cols-2">
          {CENARIOS.map((c) => (
            <Card key={c.id} className="app-card-hover p-4">
              <button className="w-full text-left" onClick={() => { setCenario(c); setFase('aprender'); setMensagens([]); setUsadas([]); }}>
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

  if (fase === 'aprender') {
    return (
      <div className="mx-auto max-w-3xl">
        <Button variant="ghost" size="sm" onClick={() => setCenario(null)}><ArrowLeft size={16} />Cenários</Button>
        <Card className="app-hero mt-4 border-0 p-5 text-white">
          <h1 className="flex items-center gap-2 text-xl font-extrabold"><BookOpen size={22} />{cenario.titulo}: aprenda as frases</h1>
          <p className="mt-1 text-sm text-blue-100">Ouça cada frase e repita em voz alta. Só depois vá praticar.</p>
        </Card>
        <div className="mt-4 space-y-2">
          {banco.map((f, i) => (
            <Card key={i} className="flex items-center gap-3 p-4">
              <button onClick={() => speakEnglish(f.en)} className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl bg-blue-50 text-blue-700">
                <Volume2 size={20} />
              </button>
              <div className="min-w-0">
                <p className="aula-exemplo-en">{f.en}</p>
                <p className="aula-exemplo-pt">{f.pt}</p>
              </div>
            </Card>
          ))}
        </div>
        <Button className="mt-5 w-full" onClick={() => setFase('guiado')}>
          <GraduationCap size={18} />Já aprendi. Praticar guiado.
        </Button>
      </div>
    );
  }

  return (
    <div className="mx-auto flex max-w-3xl flex-col" style={{ minHeight: '70vh' }}>
      <div className="flex items-center justify-between">
        <Button variant="ghost" size="sm" onClick={() => setFase('aprender')}><ArrowLeft size={16} />Frases</Button>
        <div className="flex items-center gap-2">
          <Badge className="bg-blue-50 text-blue-700">{cenario.titulo}</Badge>
          <button onClick={() => setFase(fase === 'guiado' ? 'livre' : 'guiado')} className="text-xs font-bold text-violet-600">
            {fase === 'guiado' ? 'Ir para livre' : 'Voltar ao guiado'}
          </button>
        </div>
      </div>

      {fase === 'guiado' && alvo && (
        <Alert variant="info" className="mt-3">
          Agora fale: <strong>{alvo.en}</strong>
        </Alert>
      )}

      <div className="mt-4 flex-1 space-y-3 overflow-y-auto pb-4">
        {!mensagens.length && <Alert variant="info">{fase === 'guiado' ? 'Toque numa resposta sugerida abaixo, ou escolha uma e fale no microfone.' : 'Converse livremente em ingles.'}</Alert>}
        {mensagens.map((m, i) => (
          <div key={i} className={cn('flex', m.role === 'user' ? 'justify-end' : 'justify-start')}>
            <div className={cn('max-w-[85%] rounded-2xl px-4 py-3', m.role === 'user' ? 'bg-blue-600 text-white' : 'border border-slate-200 bg-white text-slate-800')}>
              <p className="text-sm leading-6">{m.content}</p>
              {m.role === 'assistant' && (
                <button onClick={() => speakEnglish(m.content)} className="mt-1 inline-flex items-center gap-1 text-xs font-bold text-blue-600"><Volume2 size={14} />Ouvir</button>
              )}
            </div>
          </div>
        ))}
        {enviando && <p className="flex items-center gap-2 text-sm text-slate-500"><Loader2 size={16} className="animate-spin" />pensando...</p>}
      </div>

      {fase === 'guiado' && sugestoes.length > 0 && (
        <div className="mb-3 space-y-2">
          <p className="text-xs font-bold uppercase text-slate-500">Respostas sugeridas (toque para enviar, ou segure o mic e fale)</p>
          {sugestoes.map((f, i) => (
            <div key={i} className="flex items-center gap-2 rounded-2xl border border-slate-200 bg-white p-2">
              <button onClick={() => setAlvo(f)} className={cn('flex h-9 w-9 shrink-0 items-center justify-center rounded-xl', alvo?.en === f.en ? 'bg-rose-100 text-rose-600' : 'bg-slate-100 text-slate-500')}>
                <Mic size={16} />
              </button>
              <button onClick={() => usarSugestao(f)} className="min-w-0 flex-1 text-left">
                <p className="truncate text-sm font-bold text-slate-800">{f.en}</p>
                <p className="truncate text-xs text-slate-500">{f.pt}</p>
              </button>
              <button onClick={() => speakEnglish(f.en)} className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-blue-50 text-blue-600"><Volume2 size={16} /></button>
            </div>
          ))}
        </div>
      )}

      {erro && <Alert variant="error" className="mb-3">{erro}</Alert>}

      <form onSubmit={enviarTexto} className="flex items-center gap-2">
        <input value={texto} onChange={(e) => setTexto(e.target.value)} placeholder={fase === 'guiado' ? 'Ou digite sua resposta...' : 'Digite em ingles...'} className="w-full rounded-2xl border border-slate-300 bg-white px-4 py-3 text-sm outline-none focus:border-blue-500" />
        <Button type="submit" disabled={enviando || !texto.trim()}><Send size={18} /></Button>
        {gravando ? <Button type="button" variant="danger" onClick={pararGravacao}><Square size={18} /></Button> : <Button type="button" variant="outline" disabled={enviando} onClick={iniciarGravacao}><Mic size={18} /></Button>}
      </form>
      <p className="mt-2 text-center text-xs text-slate-500">No guiado: escolha a frase, ouça, e fale no microfone.</p>
    </div>
  );
}