import { useEffect, useMemo, useState } from 'react';
import {
  ArrowLeft,
  Shield,
  Plus,
  Pencil,
  Trash2,
  Save,
  Loader2,
  X
} from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import { getLearningPath } from '../lib/supabase.js';
import {
  checkIsAdmin,
  saveModule,
  deleteModule,
  saveLesson,
  deleteLesson,
  saveExercise,
  deleteExercise,
  buildExerciseData
} from '../lib/admin.js';

const LEVELS = ['a1', 'a2', 'b1', 'b2', 'c1', 'c2'];
const TYPES = ['drag_drop', 'dictation', 'pronunciation'];

const inputClass =
  'w-full rounded-xl border border-slate-300 bg-white px-3 py-2 text-sm text-slate-900 outline-none focus:border-blue-500 focus:ring-2 focus:ring-blue-200';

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
    const extras = bank.filter((word) => !answerWords.includes(word));

    return {
      prompt: data.prompt ?? '',
      answer: data.answer ?? answerWords.join(' '),
      extras: extras.join(' ')
    };
  }

  if (exercise?.type === 'dictation') {
    return {
      prompt: data.prompt ?? 'Listen and write exactly in English.',
      text: data.text ?? '',
      translation: data.translation ?? ''
    };
  }

  return {
    phrase: data.phrase ?? '',
    translation: data.translation ?? '',
    hint: data.hint ?? ''
  };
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

  async function reload() {
    const path = await getLearningPath();
    setModules(path);
    return path;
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
        }
      } catch (initError) {
        setError(initError?.message ?? 'Erro ao carregar.');
      } finally {
        setLoading(false);
      }
    }

    init();
  }, [profile?.id]);

  const currentModule = useMemo(
    () => modules.find((item) => item.id === moduleId) ?? null,
    [modules, moduleId]
  );

  const lessons = currentModule?.lessons ?? [];

  const currentLesson = useMemo(
    () => lessons.find((item) => item.id === lessonId) ?? null,
    [lessons, lessonId]
  );

  const exercises = currentLesson?.exercises ?? [];

  function startModule(module) {
    setEditing({
      kind: 'module',
      data: module
        ? { ...module }
        : { title: '', description: '', track: 'grammar', position: modules.length + 1, cefr_level: 'a1', can_do: '', estimated_hours: 100, published: true }
    });
  }

  function startLesson(lesson) {
    if (!moduleId) return;
    setEditing({
      kind: 'lesson',
      data: lesson
        ? { ...lesson }
        : { module_id: moduleId, title: '', description: '', position: lessons.length + 1, cefr_level: currentModule?.cefr_level ?? 'a1', can_do: '', input_content: '', structure_content: '', explanation_pt: '', published: true }
    });
  }

  function startExercise(exercise) {
    if (!lessonId) return;
    setEditing({
      kind: 'exercise',
      data: exercise
        ? { ...exercise, fields: exerciseToFields(exercise) }
        : { lesson_id: lessonId, type: 'drag_drop', title: '', instructions: '', difficulty: 1, position: exercises.length + 1, published: true, fields: { prompt: '', answer: '', extras: '' } }
    });
  }

  function updateEditing(patch) {
    setEditing((current) => ({ ...current, data: { ...current.data, ...patch } }));
  }

  function updateFields(patch) {
    setEditing((current) => ({
      ...current,
      data: { ...current.data, fields: { ...current.data.fields, ...patch } }
    }));
  }

  async function handleSave() {
    setSaving(true);
    setError('');
    setMessage('');

    try {
      if (editing.kind === 'module') {
        await saveModule(editing.data);
      } else if (editing.kind === 'lesson') {
        const saved = await saveLesson(editing.data);
        setLessonId(saved.id);
      } else {
        const payload = {
          ...editing.data,
          data: buildExerciseData(editing.data.type, editing.data.fields ?? {})
        };
        delete payload.fields;
        await saveExercise(payload);
      }

      await reload();
      setEditing(null);
      setMessage('Salvo com sucesso.');
    } catch (saveError) {
      setError(saveError?.message ?? 'Erro ao salvar.');
    } finally {
      setSaving(false);
    }
  }

  async function handleDelete(kind, id) {
    if (!window.confirm('Excluir este item e tudo que depende dele?')) return;

    setSaving(true);
    setError('');

    try {
      if (kind === 'module') {
        await deleteModule(id);
        setModuleId('');
        setLessonId('');
      } else if (kind === 'lesson') {
        await deleteLesson(id);
        setLessonId('');
      } else {
        await deleteExercise(id);
      }

      await reload();
      setMessage('Excluído.');
    } catch (deleteError) {
      setError(deleteError?.message ?? 'Erro ao excluir.');
    } finally {
      setSaving(false);
    }
  }

  if (loading) {
    return (
      <div className="flex min-h-[40vh] items-center justify-center">
        <Loader2 className="animate-spin text-blue-600" size={30} />
      </div>
    );
  }

  if (!isAdmin) {
    return (
      <div className="mx-auto max-w-2xl">
        <Button variant="ghost" size="sm" onClick={onBack}>
          <ArrowLeft size={16} />
          Voltar
        </Button>
        <Alert variant="error" className="mt-4">
          Sua conta não tem permissão de administrador. Faça login com a conta autorizada.
        </Alert>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-3xl">
      <Button variant="ghost" size="sm" onClick={onBack}>
        <ArrowLeft size={16} />
        Voltar
      </Button>

      <Card className="app-hero mt-4 border-0 p-5 text-white">
        <div className="flex items-center gap-3">
          <span className="flex h-12 w-12 items-center justify-center rounded-2xl bg-white/15">
            <Shield size={22} />
          </span>
          <div>
            <h1 className="text-xl font-extrabold">Painel de conteúdo</h1>
            <p className="text-sm text-blue-100">Crie e edite sem escrever SQL</p>
          </div>
        </div>
      </Card>

      {message && <Alert variant="success" className="mt-4">{message}</Alert>}
      {error && <Alert variant="error" className="mt-4">{error}</Alert>}

      <Card className="mt-4 p-4">
        <div className="flex items-center justify-between">
          <h2 className="font-extrabold text-slate-900">Módulo</h2>
          <Button size="sm" variant="outline" onClick={() => startModule(null)}>
            <Plus size={16} />
            Novo
          </Button>
        </div>

        <select
          className={inputClass + ' mt-3'}
          value={moduleId}
          onChange={(event) => { setModuleId(event.target.value); setLessonId(''); }}
        >
          <option value="">Selecione</option>
          {modules.map((item) => (
            <option key={item.id} value={item.id}>
              {item.position}. {item.title}
            </option>
          ))}
        </select>

        {currentModule && (
          <div className="mt-3 flex gap-2">
            <Button size="sm" variant="outline" onClick={() => startModule(currentModule)}>
              <Pencil size={16} />
              Editar
            </Button>
            <Button size="sm" variant="danger" onClick={() => handleDelete('module', currentModule.id)}>
              <Trash2 size={16} />
              Excluir
            </Button>
          </div>
        )}
      </Card>

      {currentModule && (
        <Card className="mt-4 p-4">
          <div className="flex items-center justify-between">
            <h2 className="font-extrabold text-slate-900">Lição</h2>
            <Button size="sm" variant="outline" onClick={() => startLesson(null)}>
              <Plus size={16} />
              Nova
            </Button>
          </div>

          <select
            className={inputClass + ' mt-3'}
            value={lessonId}
            onChange={(event) => setLessonId(event.target.value)}
          >
            <option value="">Selecione</option>
            {lessons.map((item) => (
              <option key={item.id} value={item.id}>
                {item.position}. {item.title}
              </option>
            ))}
          </select>

          {currentLesson && (
            <div className="mt-3 flex gap-2">
              <Button size="sm" variant="outline" onClick={() => startLesson(currentLesson)}>
                <Pencil size={16} />
                Editar
              </Button>
              <Button size="sm" variant="danger" onClick={() => handleDelete('lesson', currentLesson.id)}>
                <Trash2 size={16} />
                Excluir
              </Button>
            </div>
          )}
        </Card>
      )}

      {currentLesson && (
        <Card className="mt-4 p-4">
          <div className="flex items-center justify-between">
            <h2 className="font-extrabold text-slate-900">Exercícios</h2>
            <Button size="sm" variant="outline" onClick={() => startExercise(null)}>
              <Plus size={16} />
              Novo
            </Button>
          </div>

          <div className="mt-3 space-y-2">
            {exercises.map((item) => (
              <div key={item.id} className="flex items-center justify-between rounded-xl border border-slate-200 p-3">
                <div>
                  <Badge>{item.type}</Badge>
                  <p className="mt-1 text-sm font-bold text-slate-800">{item.title}</p>
                </div>
                <div className="flex gap-2">
                  <Button size="sm" variant="outline" onClick={() => startExercise(item)}>
                    <Pencil size={14} />
                  </Button>
                  <Button size="sm" variant="danger" onClick={() => handleDelete('exercise', item.id)}>
                    <Trash2 size={14} />
                  </Button>
                </div>
              </div>
            ))}
            {!exercises.length && <p className="text-sm text-slate-500">Nenhum exercício ainda.</p>}
          </div>
        </Card>
      )}

      {editing && (
        <Card className="mt-4 border-blue-300 p-4">
          <div className="flex items-center justify-between">
            <h2 className="font-extrabold text-slate-900">
              {editing.kind === 'module' ? 'Módulo' : editing.kind === 'lesson' ? 'Lição' : 'Exercício'}
            </h2>
            <Button size="sm" variant="ghost" onClick={() => setEditing(null)}>
              <X size={16} />
            </Button>
          </div>

          <div className="mt-4 space-y-3">
            <Field label="Título">
              <input className={inputClass} value={editing.data.title ?? ''} onChange={(e) => updateEditing({ title: e.target.value })} />
            </Field>

            {editing.kind !== 'exercise' && (
              <>
                <Field label="Descrição">
                  <textarea rows={2} className={inputClass} value={editing.data.description ?? ''} onChange={(e) => updateEditing({ description: e.target.value })} />
                </Field>

                <div className="grid grid-cols-2 gap-3">
                  <Field label="Nível CEFR">
                    <select className={inputClass} value={editing.data.cefr_level ?? 'a1'} onChange={(e) => updateEditing({ cefr_level: e.target.value })}>
                      {LEVELS.map((level) => <option key={level} value={level}>{level.toUpperCase()}</option>)}
                    </select>
                  </Field>
                  <Field label="Posição">
                    <input type="number" className={inputClass} value={editing.data.position ?? 1} onChange={(e) => updateEditing({ position: e.target.value })} />
                  </Field>
                </div>

                <Field label="Can-do (meta da lição/módulo)">
                  <input className={inputClass} value={editing.data.can_do ?? ''} onChange={(e) => updateEditing({ can_do: e.target.value })} />
                </Field>
              </>
            )}

            {editing.kind === 'module' && (
              <div className="grid grid-cols-2 gap-3">
                <Field label="Trilha">
                  <select className={inputClass} value={editing.data.track ?? 'grammar'} onChange={(e) => updateEditing({ track: e.target.value })}>
                    <option value="grammar">grammar</option>
                    <option value="conversation">conversation</option>
                  </select>
                </Field>
                <Field label="Horas estimadas">
                  <input type="number" className={inputClass} value={editing.data.estimated_hours ?? 0} onChange={(e) => updateEditing({ estimated_hours: e.target.value })} />
                </Field>
              </div>
            )}

            {editing.kind === 'lesson' && (
              <>
                <Field label="Input (diálogo/texto)">
                  <textarea rows={4} className={inputClass} value={editing.data.input_content ?? ''} onChange={(e) => updateEditing({ input_content: e.target.value })} />
                </Field>
                <Field label="Estrutura (explicação)">
                  <textarea rows={4} className={inputClass} value={editing.data.structure_content ?? ''} onChange={(e) => updateEditing({ structure_content: e.target.value })} />
                </Field>
                <Field label="Explicação curta em português (opcional)">
                  <textarea rows={2} className={inputClass} value={editing.data.explanation_pt ?? ''} onChange={(e) => updateEditing({ explanation_pt: e.target.value })} />
                </Field>
              </>
            )}

            {editing.kind === 'exercise' && (
              <>
                <div className="grid grid-cols-3 gap-3">
                  <Field label="Tipo">
                    <select
                      className={inputClass}
                      value={editing.data.type}
                      onChange={(e) => updateEditing({ type: e.target.value, fields: {} })}
                    >
                      {TYPES.map((type) => <option key={type} value={type}>{type}</option>)}
                    </select>
                  </Field>
                  <Field label="Dificuldade">
                    <input type="number" min="1" max="5" className={inputClass} value={editing.data.difficulty ?? 1} onChange={(e) => updateEditing({ difficulty: e.target.value })} />
                  </Field>
                  <Field label="Posição">
                    <input type="number" className={inputClass} value={editing.data.position ?? 1} onChange={(e) => updateEditing({ position: e.target.value })} />
                  </Field>
                </div>

                <Field label="Instruções">
                  <input className={inputClass} value={editing.data.instructions ?? ''} onChange={(e) => updateEditing({ instructions: e.target.value })} />
                </Field>

                {editing.data.type === 'drag_drop' && (
                  <>
                    <Field label="Frase em português (prompt)">
                      <input className={inputClass} value={editing.data.fields?.prompt ?? ''} onChange={(e) => updateFields({ prompt: e.target.value })} />
                    </Field>
                    <Field label="Frase correta em inglês (sem ponto final)">
                      <input className={inputClass} value={editing.data.fields?.answer ?? ''} onChange={(e) => updateFields({ answer: e.target.value })} />
                    </Field>
                    <Field label="Palavras distratoras (separadas por espaço)">
                      <input className={inputClass} value={editing.data.fields?.extras ?? ''} onChange={(e) => updateFields({ extras: e.target.value })} />
                    </Field>
                  </>
                )}

                {editing.data.type === 'dictation' && (
                  <>
                    <Field label="Frase em inglês (áudio)">
                      <input className={inputClass} value={editing.data.fields?.text ?? ''} onChange={(e) => updateFields({ text: e.target.value })} />
                    </Field>
                    <Field label="Tradução">
                      <input className={inputClass} value={editing.data.fields?.translation ?? ''} onChange={(e) => updateFields({ translation: e.target.value })} />
                    </Field>
                  </>
                )}

                {editing.data.type === 'pronunciation' && (
                  <>
                    <Field label="Frase em inglês">
                      <input className={inputClass} value={editing.data.fields?.phrase ?? ''} onChange={(e) => updateFields({ phrase: e.target.value })} />
                    </Field>
                    <Field label="Tradução">
                      <input className={inputClass} value={editing.data.fields?.translation ?? ''} onChange={(e) => updateFields({ translation: e.target.value })} />
                    </Field>
                    <Field label="Dica de pronúncia">
                      <input className={inputClass} value={editing.data.fields?.hint ?? ''} onChange={(e) => updateFields({ hint: e.target.value })} />
                    </Field>
                  </>
                )}
              </>
            )}
          </div>

          <Button className="mt-5 w-full" onClick={handleSave} disabled={saving}>
            {saving ? <Loader2 size={18} className="animate-spin" /> : <Save size={18} />}
            Salvar
          </Button>
        </Card>
      )}
    </div>
  );
}