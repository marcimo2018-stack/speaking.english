import { useEffect, useRef, useState } from 'react';
import {
  ArrowLeft,
  Compass,
  GraduationCap,
  RotateCcw,
  Info,
  Check,
  Loader2,
  Shield,
  Download,
  Upload,
  FileSpreadsheet
} from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import AdminScreen from './AdminScreen.jsx';
import { checkIsAdmin } from '../lib/admin.js';
import { exportContent, importContent, exportProgressCsv } from '../lib/backup.js';
import { getVoz, setVoz, urlAmostra } from '../lib/voz.js';
import { speakEnglish } from '../lib/googleAI.js';

const LEVELS = [
  { value: 'a1', label: 'A1 - Iniciante' },
  { value: 'a2', label: 'A2 - Basico' },
  { value: 'b1', label: 'B1 - Intermediario' },
  { value: 'b2', label: 'B2 - Intermediario avancado' },
  { value: 'c1', label: 'C1 - Avancado' },
  { value: 'c2', label: 'C2 - Maestria' }
];

export default function SettingsScreen({
  profile,
  learningState,
  exploreMode,
  onToggleExplore,
  onChangeLevel,
  onRedoPlacement,
  onBack
}) {
  const [saving, setSaving] = useState(false);
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState('');
  const [error, setError] = useState('');
  const [showAdmin, setShowAdmin] = useState(false);
  const [isAdmin, setIsAdmin] = useState(false);
  const fileRef = useRef(null);

  const currentLevel = String(learningState?.cefr_level ?? 'a1').toLowerCase();
  const [voz, setVozEstado] = useState(() => getVoz());

  function escolherVoz(v) {
    setVoz(v);
    setVozEstado(v);
    speakEnglish('Hello, how are you today?', { url: urlAmostra(v) });
  }

  useEffect(() => {
    async function load() {
      if (profile?.is_guest) { setIsAdmin(false); return; }
      setIsAdmin(await checkIsAdmin(profile?.id));
    }
    load();
  }, [profile?.id, profile?.is_guest]);

  async function run(action, successMessage) {
    setSaving(true);
    setError('');
    setMessage('');

    try {
      await action();
      setMessage(successMessage);
    } catch (actionError) {
      setError(actionError?.message ?? 'Não foi possível salvar.');
    } finally {
      setSaving(false);
    }
  }

  async function handleExportContent() {
    setBusy(true);
    setError('');
    setMessage('');

    try {
      const result = await exportContent();
      setMessage('Backup gerado: ' + result.modules + ' módulos, ' + result.lessons + ' lições, ' + result.exercises + ' exercícios.');
    } catch (exportError) {
      setError(exportError?.message ?? 'Erro ao exportar.');
    } finally {
      setBusy(false);
    }
  }

  async function handleExportProgress() {
    setBusy(true);
    setError('');
    setMessage('');

    try {
      const total = await exportProgressCsv(profile);
      setMessage('CSV gerado com ' + total + ' linhas de progresso.');
    } catch (csvError) {
      setError(csvError?.message ?? 'Erro ao exportar progresso.');
    } finally {
      setBusy(false);
    }
  }

  async function handleFileChange(event) {
    const file = event.target.files?.[0];
    event.target.value = '';
    if (!file) return;

    if (!window.confirm('Importar este backup? Itens com o mesmo ID serão atualizados. Nada é apagado.')) return;

    setBusy(true);
    setError('');
    setMessage('');

    try {
      const text = await file.text();
      const payload = JSON.parse(text);
      const result = await importContent(payload);
      setMessage('Importado: ' + result.modules + ' módulos, ' + result.lessons + ' lições, ' + result.exercises + ' exercícios. Recarregue o app.');
    } catch (importError) {
      setError(importError?.message ?? 'Erro ao importar.');
    } finally {
      setBusy(false);
    }
  }

  if (showAdmin) {
    return <AdminScreen profile={profile} onBack={() => setShowAdmin(false)} />;
  }

  return (
    <div className="mx-auto max-w-3xl">
      <Button variant="ghost" size="sm" onClick={onBack}>
        <ArrowLeft size={16} />
        Voltar
      </Button>

      <Card className="app-hero animate-fade-in-up mt-4 border-0 p-5 text-white">
        <div className="flex items-center gap-3">
          <span className="flex h-12 w-12 items-center justify-center rounded-2xl bg-white/15">
            <Compass size={22} />
          </span>
          <div>
            <h1 className="text-xl font-extrabold">Preferências</h1>
            <p className="text-sm text-blue-100">
              {profile?.is_guest ? 'Modo visitante' : profile?.email}
            </p>
          </div>
        </div>
      </Card>

      {message && <Alert variant="success" className="mt-4">{message}</Alert>}
      {error && <Alert variant="error" className="mt-4">{error}</Alert>}

      {!profile?.is_guest && isAdmin && (
        <Card className="mt-4 p-5">
          <div className="flex items-center gap-2">
            <Shield size={18} className="text-emerald-600" />
            <h2 className="text-lg font-extrabold text-slate-900">Administração</h2>
          </div>
          <p className="mt-2 text-sm text-slate-600">
            Crie e edite módulos, lições e exercícios direto pelo app.
          </p>
          <Button className="mt-4" onClick={() => setShowAdmin(true)}>
            <Shield size={18} />
            Abrir painel de conteúdo
          </Button>
        </Card>
      )}

      {isAdmin && (<Card className="mt-4 p-5">
        <div className="flex items-center gap-2">
          <Download size={18} className="text-blue-600" />
          <h2 className="text-lg font-extrabold text-slate-900">Backup e dados</h2>
        </div>

        <p className="mt-2 text-sm text-slate-600">
          Guarde uma cópia do conteúdo do curso e do seu progresso. O arquivo JSON pode ser
          importado depois, inclusive em outro projeto Supabase.
        </p>

        <div className="mt-4 flex flex-col gap-3 sm:flex-row">
          <Button variant="outline" onClick={handleExportContent} disabled={busy}>
            {busy ? <Loader2 size={18} className="animate-spin" /> : <Download size={18} />}
            Exportar conteúdo
          </Button>

          <Button variant="outline" onClick={handleExportProgress} disabled={busy}>
            <FileSpreadsheet size={18} />
            Exportar progresso CSV
          </Button>

          {isAdmin && (
            <>
              <Button variant="outline" onClick={() => fileRef.current?.click()} disabled={busy}>
                <Upload size={18} />
                Importar conteúdo
              </Button>
              <input
                ref={fileRef}
                type="file"
                accept="application/json,.json"
                className="hidden"
                onChange={handleFileChange}
              />
            </>
          )}
        </div>

        <p className="mt-3 text-xs text-slate-400">
          A importação atualiza itens existentes pelo ID e cria os novos. Nada é apagado.
        </p>
      </Card>)}

      <Card className="mt-4 p-5">
        <div className="flex items-center gap-2">
          <Compass size={18} className="text-blue-600" />
          <h2 className="text-lg font-extrabold text-slate-900">Voz do áudio</h2>
        </div>

        <p className="mt-2 text-sm text-slate-600">
          Escolha a voz que você prefere ouvir nos ditados e nas frases de pronúncia.
          Ao tocar em uma opção, você ouve uma amostra.
        </p>

        <div className="mt-4 grid gap-2 sm:grid-cols-2">
          <button
            onClick={() => escolherVoz('f')}
            className={
              'rounded-2xl border px-4 py-3 text-left text-sm font-semibold transition ' +
              (voz === 'f' ? 'border-blue-500 bg-blue-50 text-blue-800' : 'border-slate-200 bg-white text-slate-700 hover:bg-slate-50')
            }
          >
            Feminina
            {voz === 'f' && <Check size={16} className="ml-2 inline" />}
          </button>

          <button
            onClick={() => escolherVoz('m')}
            className={
              'rounded-2xl border px-4 py-3 text-left text-sm font-semibold transition ' +
              (voz === 'm' ? 'border-blue-500 bg-blue-50 text-blue-800' : 'border-slate-200 bg-white text-slate-700 hover:bg-slate-50')
            }
          >
            Masculina
            {voz === 'm' && <Check size={16} className="ml-2 inline" />}
          </button>
        </div>
      </Card>
      <Card className="mt-4 p-5">
        <div className="flex items-start justify-between gap-4">
          <div>
            <div className="flex items-center gap-2">
              <Compass size={18} className="text-blue-600" />
              <h2 className="text-lg font-extrabold text-slate-900">Modo exploração</h2>
            </div>
            <p className="mt-2 text-sm text-slate-600">
              Libera todas as lições, inclusive B2, C1 e C2, sem exigir 80% nas anteriores.
            </p>
          </div>

          <button
            onClick={onToggleExplore}
            className={
              'relative h-8 w-14 shrink-0 rounded-full transition ' +
              (exploreMode ? 'bg-emerald-500' : 'bg-slate-300')
            }
          >
            <span
              className={
                'absolute top-1 h-6 w-6 rounded-full bg-white shadow transition-all ' +
                (exploreMode ? 'left-7' : 'left-1')
              }
            />
          </button>
        </div>

        <div className="mt-4">
          {exploreMode ? (
            <Badge className="bg-emerald-50 text-emerald-700">Exploração ativa</Badge>
          ) : (
            <Badge className="bg-blue-50 text-blue-700">Progressão rígida ativa</Badge>
          )}
        </div>
      </Card>

      <Card className="mt-4 p-5">
        <div className="flex items-center gap-2">
          <GraduationCap size={18} className="text-violet-600" />
          <h2 className="text-lg font-extrabold text-slate-900">Seu nível CEFR</h2>
        </div>

        <p className="mt-2 text-sm text-slate-600">
          Define o idioma do Tutor IA e o rigor da avaliação de pronúncia.
        </p>

        <div className="mt-4 grid gap-2 sm:grid-cols-2">
          {LEVELS.map((level) => (
            <button
              key={level.value}
              disabled={saving}
              onClick={() => run(() => onChangeLevel(level.value), 'Nível atualizado para ' + level.value.toUpperCase() + '.')}
              className={
                'flex items-center justify-between rounded-2xl border px-4 py-3 text-left text-sm font-semibold transition disabled:opacity-50 ' +
                (currentLevel === level.value
                  ? 'border-violet-500 bg-violet-50 text-violet-800'
                  : 'border-slate-200 bg-white text-slate-700 hover:bg-slate-50')
              }
            >
              {level.label}
              {currentLevel === level.value && <Check size={16} />}
            </button>
          ))}
        </div>
      </Card>

      <Card className="mt-4 p-5">
        <div className="flex items-center gap-2">
          <RotateCcw size={18} className="text-amber-600" />
          <h2 className="text-lg font-extrabold text-slate-900">Refazer nivelamento</h2>
        </div>

        <p className="mt-2 text-sm text-slate-600">
          Volta ao teste inicial de 5 perguntas. Seu progresso não é apagado.
        </p>

        <Button
          variant="outline"
          className="mt-4"
          disabled={saving}
          onClick={() => run(onRedoPlacement, 'Nivelamento liberado. Volte para a tela inicial.')}
        >
          {saving ? <Loader2 size={18} className="animate-spin" /> : <RotateCcw size={18} />}
          Refazer teste de nível
        </Button>
      </Card>

      <Card className="mt-4 p-5">
        <div className="flex items-center gap-2">
          <Info size={18} className="text-slate-500" />
          <h2 className="text-lg font-extrabold text-slate-900">Sobre o sistema</h2>
        </div>

        <div className="mt-3 space-y-1 text-sm text-slate-600">
          <p><strong>App:</strong> Speaking English (PWA)</p>
          <p><strong>Currículo:</strong> A1, A2, B1, B2, C1, C2</p>
          <p><strong>Domínio de lição:</strong> média das últimas 3 tentativas ≥ 80%</p>
          <p><strong>Revisão:</strong> 90%+ em 7 dias, 80%+ em 3, 60%+ em 1, abaixo hoje</p>
        </div>
      </Card>
    </div>
  );
}