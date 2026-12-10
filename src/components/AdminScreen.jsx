import { useEffect, useMemo, useState } from 'react';
import {
  ArrowLeft, Shield, Plus, Pencil, Trash2, Save, Loader2, X,
  Sparkles, KeyRound, CheckCircle2, Wand2, BookOpen
} from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import { supabase, getLearningPath } from '../lib/supabase.js';
import AulaIaCard from './AulaIaCard.jsx';
import {
  checkIsAdmin, saveModule, deleteModule, saveLesson, deleteLesson,
  saveExercise, deleteExercise, buildExerciseData
} from '../lib/admin.js';

const LEVELS = ['a1','a2','b1','b2','c1','c2'];
const TYPES = ['drag_drop','dictation','pronunciation'];
const PROVIDERS = [
  { id: 'gemini', label: 'Google Gemini', model: 'gemini-2.5-flash' },
  { id: 'openai', label: 'OpenAI', model: 'gpt-4o-mini' },
  { id: 'anthropic', label: 'Anthropic Claude', model: 'claude-3-5-sonnet-latest' },
  { id: 'groq', label: 'Groq', model: 'llama-3.3-70b-versatile' },
  { id: 'deepseek', label: 'DeepSeek', model: 'deepseek-chat' },
  { id: 'custom', label: 'Custom (OpenAI compativel)', model: '' }
];

const inputClass = 'w-full rounded-xl border border-slate-300 bg-white px-3 py-2 text-sm text-slate-900 outline-none focus:border-blue-500 focus:ring-2 focus:ring-blue-200';

function Field({ label, children }) {
  return (
    <label className="block">
      <span className="mb-1 block text-xs font-bold uppercase tracking-wide text-slate-500">{label}</span>
      {children}
    </label>
  );
}

function exerciseToFields(exercise) {
  const data = exercise?.data ?? {};
  if (exercise?.type === 'drag_drop') {
    const answerWords = Array.isArray(data.answerWords) ? data.answerWords : [];
    const bank = Array.isArray(data.wordBank) ? data.wordBank : [];
    return { prompt: data.prompt ?? '', answer: data.answer ?? answerWords.join(' '), extras: bank.filter((w) => !answerWords.includes(w)).join(' ') };
  }
  if (exercise?.type === 'dictation') {
    return { prompt: data.prompt ?? 'Listen and write exactly in English.', text: data.text ?? '', translation: data.translation ?? '' };
  }
  return { phrase: data.phrase ?? '', translation: data.translation ?? '', hint: data.hint ?? '' };
}

function lerErroFn(error) {
  return (async () => {
    try {
      const corpo = await error?.context?.json();
      if (corpo?.error) return corpo.error;
    } catch { /* ignora */ }
    return error?.message ?? 'Falha na chamada.';
  })();
}

export default function AdminScreen({ profile, onBack }) {
  const [isAdmin, setIsAdmin] = useState(null);
  const [modules, setModules] = useState([]);
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState('');
  const [message, setMessage] = useState('');

  const [moduleId, setModuleId] = useState('');
  const [lessonId, setLessonId] = useState('');
  const [editing, setEditing] = useState(null);

  const [aiCfg, setAiCfg] = useState(null);
  const [aiForm, setAiForm] = useState({ provider: 'gemini', model: 'gemini-2.5-flash', baseUrl: '', apiKey: '' });
  const [aiBusy, setAiBusy] = useState(false);
  const [modelos, setModelos] = useState([]);

  const [genTopic, setGenTopic] = useState('');
  const [genQty, setGenQty] = useState(8);
  const [genPreview, setGenPreview] = useState([]);
  const [genLesson, setGenLesson] = useState(null);
  const [genBusy, setGenBusy] = useState(false);

  async function reload() {
    const path = await getLearningPath(true);
    setModules(path);
    return path;
  }

  async function loadAiConfig() {
    try {
      const { data } = await supabase.from('ai_runtime_config').select('provider,model,base_url,key_hint').eq('id', 1).maybeSingle();
      if (data) {
        setAiCfg(data);
        setAiForm((f) => ({ ...f, provider: data.provider, model: data.model, baseUrl: data.base_url ?? '' }));
      }
    } catch { /* ignora */ }
  }

  useEffect(() => {
    async function init() {
      setLoading(true);
      try {
        const admin = await checkIsAdmin(profile?.id);
        setIsAdmin(admin);
        if (admin) {
          const path = await reload();
          if (path.length) setModuleId(path[0].id);
          await loadAiConfig();
        }
      } catch (e) { setError(e?.message ?? 'Erro ao carregar.'); }
      finally { setLoading(false); }
    }
    init();
  }, [profile?.id]);

  const currentModule = useMemo(() => modules.find((m) => m.id === moduleId) ?? null, [modules, moduleId]);
  const lessons = currentModule?.lessons ?? [];
  const currentLesson = useMemo(() => lessons.find((l) => l.id === lessonId) ?? null, [lessons, lessonId]);
  const exercises = currentLesson?.exercises ?? [];

  async function buscarModelos() {
    setAiBusy(true); setError(''); setMessage('');
    try {
      const { data, error: fnError } = await supabase.functions.invoke('ai-config', {
        body: { action: 'models', provider: aiForm.provider, baseUrl: aiForm.baseUrl || null, apiKey: aiForm.apiKey }
      });
      if (fnError) throw new Error(await lerErroFn(fnError));
      if (data?.error) throw new Error(data.error);
      setModelos(data.models ?? []);
      setMessage((data.models?.length ?? 0) + ' modelos disponiveis. Clique no campo Modelo para escolher.');
    } catch (e) {
      setError(e?.message ?? 'Falha ao listar modelos.');
    } finally {
      setAiBusy(false);
    }
  }

  async function callAiConfig(action) {
    setAiBusy(true); setError(''); setMessage('');
    try {
      const { data, error: fnError } = await supabase.functions.invoke('ai-config', {
        body: { action: action === 'set' ? 'encrypt' : action, provider: aiForm.provider, model: aiForm.model, baseUrl: aiForm.baseUrl || null, apiKey: aiForm.apiKey }
      });
      if (fnError) throw new Error(await lerErroFn(fnError));
      if (data?.error) throw new Error(data.error);
      if (action === 'set') {
        const { error: upErr } = await supabase.from('ai_runtime_config').upsert({
          id: 1, provider: aiForm.provider, model: aiForm.model,
          base_url: aiForm.baseUrl || null, api_key_enc: data.enc,
          key_hint: data.hint, updated_at: new Date().toISOString()
        });
        if (upErr) throw new Error(upErr.message);
        setAiCfg({ provider: aiForm.provider, model: aiForm.model, base_url: aiForm.baseUrl || null, key_hint: data.hint });
        setAiForm((f) => ({ ...f, apiKey: '' }));
        setMessage('Chave salva com sucesso.');
      }
      if (action === 'test') setMessage('Chave valida. O provedor respondeu.');
      if (action === 'clear') {
        const { error: clrErr } = await supabase.from('ai_runtime_config').upsert({ id: 1, provider: 'gemini', model: 'gemini-2.5-flash', base_url: null, api_key_enc: null, key_hint: null, updated_at: new Date().toISOString() });
        if (clrErr) throw new Error(clrErr.message);
        setAiCfg(null); setMessage('Chave removida. Voltou ao padrao do servidor.');
      }
    } catch (e) { setError(e?.message ?? 'Falha na configuracao.'); }
    finally { setAiBusy(false); }
  }

  async function gerar(mode) {
    if (!genTopic.trim()) { setError('Descreva o topico.'); return; }
    if (mode === 'sentences' && !currentLesson) { setError('Selecione um modulo e uma licao para gerar exercicios.'); return; }
    if (mode === 'lesson' && !currentModule) { setError('Selecione um modulo para criar a licao.'); return; }

    setGenBusy(true); setError(''); setMessage('');
    setGenPreview([]); setGenLesson(null);

    try {
      const { data, error: fnError } = await supabase.functions.invoke('ai-generate', {
        body: {
          mode,
          topic: genTopic,
          level: currentLesson?.cefr_level ?? currentModule?.cefr_level ?? 'a1',
          quantity: Number(genQty) || 8,
          lessonTitle: currentLesson?.title ?? genTopic
        }
      });
      if (fnError) throw new Error(fnError.message);
      if (data?.error) throw new Error(data.error);

      setGenPreview(data.sentences ?? []);
      if (mode === 'lesson') setGenLesson(data.lesson ?? null);
      setMessage((data.sentences?.length ?? 0) + ' frases geradas por ' + data.provider + ' / ' + data.model + '. Revise e salve.');
    } catch (e) { setError(e?.message ?? 'Falha ao gerar.'); }
    finally { setGenBusy(false); }
  }

  async function salvarGerados() {
    if (!genPreview.length) return;
    setSaving(true); setError('');

    try {
      let alvoLicao = currentLesson;
      let nivel = currentModule?.cefr_level ?? 'a1';

      if (genLesson) {
        const nova = await saveLesson({
          module_id: currentModule.id,
          title: genLesson.title,
          description: genLesson.description,
          position: lessons.length + 1,
          cefr_level: nivel,
          can_do: genLesson.can_do,
          input_content: genLesson.input_content,
          structure_content: genLesson.structure_content,
          explanation_pt: genLesson.explanation_pt,
          published: true
        });
        alvoLicao = nova;
        nivel = nova.cefr_level ?? nivel;
        setLessonId(nova.id);
      }

      if (!alvoLicao) throw new Error('Nenhuma licao de destino.');

      const base = genLesson ? 0 : exercises.length;
      let pos = base + 1;
      let criados = 0;
      const idioma = ['a1','a2'].includes(nivel) ? 'pt' : 'en';

      for (const frase of genPreview) {
        const palavras = String(frase.en).replace(/[.,;:!?"]/g, '').split(/\s+/).filter(Boolean);
        const extras = ['the','is','are','was','have','will','not','to','my','your'].filter((w) => !palavras.map((p) => p.toLowerCase()).includes(w)).slice(0, 4);

        const itens = [
          { type: 'drag_drop', fields: { prompt: frase.pt, answer: palavras.join(' '), extras: extras.join(' ') } },
          { type: 'dictation', fields: { prompt: idioma === 'pt' ? 'Ouça e escreva exatamente em ingles.' : 'Listen and write exactly in English.', text: frase.en, translation: frase.pt } },
          { type: 'pronunciation', fields: { phrase: frase.en, translation: frase.pt, hint: frase.hint ?? '' } }
        ];

        for (const item of itens) {
          await saveExercise({
            lesson_id: alvoLicao.id,
            type: item.type,
            title: item.type === 'drag_drop' ? 'Monte a frase' : item.type === 'dictation' ? 'Ditado' : 'Pronuncia',
            instructions: idioma === 'pt' ? 'Siga o enunciado.' : 'Follow the prompt.',
            difficulty: 2,
            position: pos,
            published: true,
            data: buildExerciseData(item.type, item.fields)
          });
          pos += 1; criados += 1;
        }
      }

      await reload();
      setGenPreview([]); setGenLesson(null); setGenTopic('');
      setMessage((genLesson ? 'Licao criada e ' : '') + criados + ' exercicios salvos permanentemente.');
    } catch (e) { setError(e?.message ?? 'Falha ao salvar.'); }
    finally { setSaving(false); }
  }

  function startModule(m) { setEditing({ kind: 'module', data: m ? { ...m } : { title: '', description: '', track: 'grammar', position: modules.length + 1, cefr_level: 'a1', can_do: '', estimated_hours: 100, published: true } }); }
  function startLesson(l) {
    if (!moduleId) return;
    setEditing({ kind: 'lesson', data: l ? { ...l } : { module_id: moduleId, title: '', description: '', position: lessons.length + 1, cefr_level: currentModule?.cefr_level ?? 'a1', can_do: '', input_content: '', structure_content: '', explanation_pt: '', published: true } });
  }
  function startExercise(e) {
    if (!lessonId) return;
    setEditing({ kind: 'exercise', data: e ? { ...e, fields: exerciseToFields(e) } : { lesson_id: lessonId, type: 'drag_drop', title: '', instructions: '', difficulty: 1, position: exercises.length + 1, published: true, fields: { prompt: '', answer: '', extras: '' } } });
  }
  function updateEditing(patch) { setEditing((c) => ({ ...c, data: { ...c.data, ...patch } })); }
  function updateFields(patch) { setEditing((c) => ({ ...c, data: { ...c.data, fields: { ...c.data.fields, ...patch } } })); }

  async function handleSave() {
    setSaving(true); setError(''); setMessage('');
    try {
      if (editing.kind === 'module') await saveModule(editing.data);
      else if (editing.kind === 'lesson') { const s = await saveLesson(editing.data); setLessonId(s.id); }
      else { const p = { ...editing.data, data: buildExerciseData(editing.data.type, editing.data.fields ?? {}) }; delete p.fields; await saveExercise(p); }
      await reload(); setEditing(null); setMessage('Salvo com sucesso.');
    } catch (e) { setError(e?.message ?? 'Erro ao salvar.'); }
    finally { setSaving(false); }
  }

  async function handleDelete(kind, id) {
    if (!window.confirm('Excluir este item e tudo que depende dele?')) return;
    setSaving(true); setError('');
    try {
      if (kind === 'module') { await deleteModule(id); setModuleId(''); setLessonId(''); }
      else if (kind === 'lesson') { await deleteLesson(id); setLessonId(''); }
      else await deleteExercise(id);
      await reload(); setMessage('Excluido.');
    } catch (e) { setError(e?.message ?? 'Erro ao excluir.'); }
    finally { setSaving(false); }
  }

  if (loading) return <div className="flex min-h-[40vh] items-center justify-center"><Loader2 className="animate-spin text-blue-600" size={30} /></div>;

  if (!isAdmin) {
    return (
      <div className="mx-auto max-w-2xl">
        <Button variant="ghost" size="sm" onClick={onBack}><ArrowLeft size={16} />Voltar</Button>
        <Alert variant="error" className="mt-4">Sua conta nao tem permissao de administrador.</Alert>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-3xl">
      <Button variant="ghost" size="sm" onClick={onBack}><ArrowLeft size={16} />Voltar</Button>

      <Card className="app-hero mt-4 border-0 p-5 text-white">
        <div className="flex items-center gap-3">
          <span className="flex h-12 w-12 items-center justify-center rounded-2xl bg-white/15"><Shield size={22} /></span>
          <div>
            <h1 className="text-xl font-extrabold">Painel de conteudo</h1>
            <p className="text-sm text-blue-100">CRUD manual e geracao com IA</p>
          </div>
        </div>
      </Card>

      {message && <Alert variant="success" className="mt-4">{message}</Alert>}
      {error && <Alert variant="error" className="mt-4">{error}</Alert>}

      <Card className="mt-4 p-4">
        <div className="flex items-center gap-2">
          <KeyRound size={18} className="text-violet-600" />
          <h2 className="font-extrabold text-slate-900">Minha chave de IA</h2>
        </div>
        {aiCfg?.key_hint ? (
          <p className="mt-2 text-sm text-slate-600">Ativa: <strong>{aiCfg.provider}</strong> / {aiCfg.model} · final ****{aiCfg.key_hint}</p>
        ) : (
          <p className="mt-2 text-sm text-slate-600">Nenhuma chave propria. Usando a chave padrao do servidor.</p>
        )}

        <div className="mt-4 grid gap-3 sm:grid-cols-2">
          <Field label="Provedor">
            <select className={inputClass} value={aiForm.provider} onChange={(e) => {
              const p = PROVIDERS.find((x) => x.id === e.target.value);
              setAiForm((f) => ({ ...f, provider: e.target.value, model: p?.model || f.model }));
            }}>
              {PROVIDERS.map((p) => <option key={p.id} value={p.id}>{p.label}</option>)}
            </select>
          </Field>
          <Field label="Modelo">
            <input className={inputClass} list="lista-modelos" value={aiForm.model} onChange={(e) => setAiForm((f) => ({ ...f, model: e.target.value }))} />
            <datalist id="lista-modelos">{modelos.map((m) => <option key={m} value={m} />)}</datalist>
          </Field>
        </div>

        {aiForm.provider === 'custom' && (
          <div className="mt-3"><Field label="Base URL"><input className={inputClass} value={aiForm.baseUrl} onChange={(e) => setAiForm((f) => ({ ...f, baseUrl: e.target.value }))} placeholder="https://api.exemplo.com/v1" /></Field></div>
        )}

        <div className="mt-3"><Field label="API key"><input type="password" className={inputClass} value={aiForm.apiKey} onChange={(e) => setAiForm((f) => ({ ...f, apiKey: e.target.value }))} placeholder="cole sua chave" /></Field></div>

        <div className="mt-4 flex flex-col gap-2 sm:flex-row">
          <Button size="sm" variant="ghost" disabled={aiBusy || !aiForm.apiKey} onClick={buscarModelos}>Buscar modelos</Button>
          <Button size="sm" variant="outline" disabled={aiBusy || !aiForm.apiKey} onClick={() => callAiConfig('test')}>{aiBusy ? <Loader2 size={16} className="animate-spin" /> : <CheckCircle2 size={16} />}Testar</Button>
          <Button size="sm" disabled={aiBusy || !aiForm.apiKey} onClick={() => callAiConfig('set')}><Save size={16} />Salvar chave</Button>
          {aiCfg?.key_hint && <Button size="sm" variant="danger" disabled={aiBusy} onClick={() => callAiConfig('clear')}><Trash2 size={16} />Remover</Button>}
        </div>
      </Card>

      <Card className="mt-4 p-4">
        <div className="flex items-center justify-between">
          <h2 className="font-extrabold text-slate-900">1. Modulo</h2>
          <Button size="sm" variant="outline" onClick={() => startModule(null)}><Plus size={16} />Novo</Button>
        </div>
        <select className={inputClass + ' mt-3'} value={moduleId} onChange={(e) => { setModuleId(e.target.value); setLessonId(''); }}>
          <option value="">Selecione</option>
          {modules.map((m) => <option key={m.id} value={m.id}>{m.position}. {m.title}</option>)}
        </select>
        {currentModule && (
          <div className="mt-3 flex gap-2">
            <Button size="sm" variant="outline" onClick={() => startModule(currentModule)}><Pencil size={16} />Editar</Button>
            <Button size="sm" variant="danger" onClick={() => handleDelete('module', currentModule.id)}><Trash2 size={16} />Excluir</Button>
          </div>
        )}
      </Card>

      <Card className="mt-4 p-4">
        <div className="flex items-center justify-between">
          <h2 className="font-extrabold text-slate-900">2. Licao</h2>
          <Button size="sm" variant="outline" disabled={!currentModule} onClick={() => startLesson(null)}><Plus size={16} />Nova</Button>
        </div>
        <select className={inputClass + ' mt-3'} value={lessonId} onChange={(e) => setLessonId(e.target.value)} disabled={!currentModule}>
          <option value="">Selecione (opcional para gerar licao nova)</option>
          {lessons.map((l) => <option key={l.id} value={l.id}>{l.position}. {l.title}</option>)}
        </select>
        {currentLesson && (
          <div className="mt-3 flex gap-2">
            <Button size="sm" variant="outline" onClick={() => startLesson(currentLesson)}><Pencil size={16} />Editar</Button>
            <Button size="sm" variant="danger" onClick={() => handleDelete('lesson', currentLesson.id)}><Trash2 size={16} />Excluir</Button>
          </div>
        )}
      </Card>

      <Card className="mt-4 border-violet-300 p-4">
        <div className="flex items-center gap-2">
          <Sparkles size={18} className="text-violet-600" />
          <h2 className="font-extrabold text-slate-900">3. Criar com IA</h2>
        </div>

        <p className="mt-2 text-sm text-slate-600">
          Usa a sua chave. Cada frase gera 3 exercicios. Tudo fica gravado no banco permanentemente.
        </p>

        {!currentModule && <Alert variant="warning" className="mt-3">Selecione um modulo no passo 1.</Alert>}
        {currentModule && !currentLesson && (
          <Alert variant="info" className="mt-3">
            Sem licao selecionada: use <strong>Gerar licao completa</strong> para criar uma nova com texto de estudo.
            Para adicionar exercicios a uma licao existente, selecione-a no passo 2.
          </Alert>
        )}

        <div className="mt-4 grid gap-3 sm:grid-cols-4">
          <div className="sm:col-span-3">
            <Field label="Topico / foco">
              <input className={inputClass} value={genTopic} onChange={(e) => setGenTopic(e.target.value)} placeholder="ex: past simple with irregular verbs" />
            </Field>
          </div>
          <Field label="Frases"><input type="number" min="1" max="30" className={inputClass} value={genQty} onChange={(e) => setGenQty(e.target.value)} /></Field>
        </div>

        <div className="mt-4 flex flex-col gap-2 sm:flex-row">
          <Button variant="outline" disabled={genBusy || !currentLesson} onClick={() => gerar('sentences')}>
            {genBusy ? <Loader2 size={16} className="animate-spin" /> : <Wand2 size={16} />}Gerar exercicios
          </Button>
          <Button variant="outline" disabled={genBusy || !currentModule} onClick={() => gerar('lesson')}>
            {genBusy ? <Loader2 size={16} className="animate-spin" /> : <BookOpen size={16} />}Gerar licao completa
          </Button>
        </div>

        {genLesson && (
          <div className="mt-4 rounded-2xl border border-violet-200 bg-violet-50 p-4">
            <p className="text-xs font-bold uppercase text-violet-700">Nova licao</p>
            <p className="mt-1 text-lg font-extrabold text-slate-900">{genLesson.title}</p>
            <p className="mt-1 text-sm text-slate-600">{genLesson.description}</p>
            <p className="mt-3 whitespace-pre-line text-sm text-slate-700"><strong>Input:</strong> {genLesson.input_content}</p>
            <p className="mt-3 whitespace-pre-line text-sm text-slate-700"><strong>Estrutura:</strong> {genLesson.structure_content}</p>
          </div>
        )}

        {genPreview.length > 0 && (
          <div className="mt-4">
            <Badge className="bg-violet-50 text-violet-700">{genPreview.length} frases para revisar</Badge>
            <div className="mt-3 max-h-64 space-y-2 overflow-y-auto">
              {genPreview.map((f, i) => (
                <div key={i} className="rounded-xl border border-slate-200 p-3">
                  <p className="text-sm font-bold text-slate-900">{f.en}</p>
                  <p className="text-xs text-slate-500">{f.pt}</p>
                </div>
              ))}
            </div>
            <Button className="mt-4 w-full" disabled={saving} onClick={salvarGerados}>
              {saving ? <Loader2 size={18} className="animate-spin" /> : <Save size={18} />}
              {genLesson ? 'Criar licao e salvar ' : 'Salvar '}{genPreview.length * 3} exercicios
            </Button>
          </div>
        )}
      </Card>

      {currentLesson && (
        <Card className="mt-4 p-4">
          <div className="flex items-center justify-between">
            <h2 className="font-extrabold text-slate-900">Exercicios ({exercises.length})</h2>
            <Button size="sm" variant="outline" onClick={() => startExercise(null)}><Plus size={16} />Novo</Button>
          </div>
          <div className="mt-3 max-h-72 space-y-2 overflow-y-auto">
            {exercises.map((e) => (
              <div key={e.id} className="flex items-center justify-between rounded-xl border border-slate-200 p-3">
                <div><Badge>{e.type}</Badge><p className="mt-1 text-sm font-bold text-slate-800">{e.title}</p></div>
                <div className="flex gap-2">
                  <Button size="sm" variant="outline" onClick={() => startExercise(e)}><Pencil size={14} /></Button>
                  <Button size="sm" variant="danger" onClick={() => handleDelete('exercise', e.id)}><Trash2 size={14} /></Button>
                </div>
              </div>
            ))}
            {!exercises.length && <p className="text-sm text-slate-500">Nenhum exercicio ainda.</p>}
          </div>
        </Card>
      )}

      {currentLesson && (
        <AulaIaCard licao={currentLesson} modulo={currentModule} onSaved={reload} />
      )}

      {editing && (
        <Card className="mt-4 border-blue-300 p-4">
          <div className="flex items-center justify-between">
            <h2 className="font-extrabold text-slate-900">{editing.kind === 'module' ? 'Modulo' : editing.kind === 'lesson' ? 'Licao' : 'Exercicio'}</h2>
            <Button size="sm" variant="ghost" onClick={() => setEditing(null)}><X size={16} /></Button>
          </div>
          <div className="mt-4 space-y-3">
            <Field label="Titulo"><input className={inputClass} value={editing.data.title ?? ''} onChange={(e) => updateEditing({ title: e.target.value })} /></Field>
            {editing.kind !== 'exercise' && (
              <>
                <Field label="Descricao"><textarea rows={2} className={inputClass} value={editing.data.description ?? ''} onChange={(e) => updateEditing({ description: e.target.value })} /></Field>
                <div className="grid grid-cols-2 gap-3">
                  <Field label="Nivel"><select className={inputClass} value={editing.data.cefr_level ?? 'a1'} onChange={(e) => updateEditing({ cefr_level: e.target.value })}>{LEVELS.map((l) => <option key={l} value={l}>{l.toUpperCase()}</option>)}</select></Field>
                  <Field label="Posicao"><input type="number" className={inputClass} value={editing.data.position ?? 1} onChange={(e) => updateEditing({ position: e.target.value })} /></Field>
                </div>
                <Field label="Can-do"><input className={inputClass} value={editing.data.can_do ?? ''} onChange={(e) => updateEditing({ can_do: e.target.value })} /></Field>
              </>
            )}
            {editing.kind === 'module' && (
              <div className="grid grid-cols-2 gap-3">
                <Field label="Trilha"><select className={inputClass} value={editing.data.track ?? 'grammar'} onChange={(e) => updateEditing({ track: e.target.value })}><option value="grammar">grammar</option><option value="conversation">conversation</option></select></Field>
                <Field label="Horas"><input type="number" className={inputClass} value={editing.data.estimated_hours ?? 0} onChange={(e) => updateEditing({ estimated_hours: e.target.value })} /></Field>
              </div>
            )}
            {editing.kind === 'lesson' && (
              <>
                <Field label="Input"><textarea rows={4} className={inputClass} value={editing.data.input_content ?? ''} onChange={(e) => updateEditing({ input_content: e.target.value })} /></Field>
                <Field label="Estrutura"><textarea rows={4} className={inputClass} value={editing.data.structure_content ?? ''} onChange={(e) => updateEditing({ structure_content: e.target.value })} /></Field>
                <Field label="Explicacao PT"><textarea rows={2} className={inputClass} value={editing.data.explanation_pt ?? ''} onChange={(e) => updateEditing({ explanation_pt: e.target.value })} /></Field>
              </>
            )}
            {editing.kind === 'exercise' && (
              <>
                <div className="grid grid-cols-3 gap-3">
                  <Field label="Tipo"><select className={inputClass} value={editing.data.type} onChange={(e) => updateEditing({ type: e.target.value, fields: {} })}>{TYPES.map((t) => <option key={t} value={t}>{t}</option>)}</select></Field>
                  <Field label="Dificuldade"><input type="number" min="1" max="5" className={inputClass} value={editing.data.difficulty ?? 1} onChange={(e) => updateEditing({ difficulty: e.target.value })} /></Field>
                  <Field label="Posicao"><input type="number" className={inputClass} value={editing.data.position ?? 1} onChange={(e) => updateEditing({ position: e.target.value })} /></Field>
                </div>
                <Field label="Instrucoes"><input className={inputClass} value={editing.data.instructions ?? ''} onChange={(e) => updateEditing({ instructions: e.target.value })} /></Field>
                {editing.data.type === 'drag_drop' && (
                  <>
                    <Field label="Prompt PT"><input className={inputClass} value={editing.data.fields?.prompt ?? ''} onChange={(e) => updateFields({ prompt: e.target.value })} /></Field>
                    <Field label="Frase EN"><input className={inputClass} value={editing.data.fields?.answer ?? ''} onChange={(e) => updateFields({ answer: e.target.value })} /></Field>
                    <Field label="Distratores"><input className={inputClass} value={editing.data.fields?.extras ?? ''} onChange={(e) => updateFields({ extras: e.target.value })} /></Field>
                  </>
                )}
                {editing.data.type === 'dictation' && (
                  <>
                    <Field label="Texto EN"><input className={inputClass} value={editing.data.fields?.text ?? ''} onChange={(e) => updateFields({ text: e.target.value })} /></Field>
                    <Field label="Traducao"><input className={inputClass} value={editing.data.fields?.translation ?? ''} onChange={(e) => updateFields({ translation: e.target.value })} /></Field>
                  </>
                )}
                {editing.data.type === 'pronunciation' && (
                  <>
                    <Field label="Frase EN"><input className={inputClass} value={editing.data.fields?.phrase ?? ''} onChange={(e) => updateFields({ phrase: e.target.value })} /></Field>
                    <Field label="Traducao"><input className={inputClass} value={editing.data.fields?.translation ?? ''} onChange={(e) => updateFields({ translation: e.target.value })} /></Field>
                    <Field label="Dica"><input className={inputClass} value={editing.data.fields?.hint ?? ''} onChange={(e) => updateFields({ hint: e.target.value })} /></Field>
                  </>
                )}
              </>
            )}
          </div>
          <Button className="mt-5 w-full" onClick={handleSave} disabled={saving}>{saving ? <Loader2 size={18} className="animate-spin" /> : <Save size={18} />}Salvar</Button>
        </Card>
      )}
    </div>
  );
}