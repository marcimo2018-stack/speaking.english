import { useState } from 'react';
import { GraduationCap, Loader2, Save, Wand2, Layers } from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import { supabase } from '../lib/supabase.js';
import { saveLesson } from '../lib/admin.js';

function normalizar(partes) {
  const p = partes ?? {};
  return {
    objetivo: String(p.objetivo ?? ''),
    situacao: String(p.situacao ?? ''),
    regra: String(p.regra ?? ''),
    formula: String(p.formula ?? ''),
    passos: Array.isArray(p.passos) ? p.passos.filter((x) => x?.texto) : [],
    tabela: p.tabela?.linhas ? { colunas: p.tabela.colunas ?? [], linhas: p.tabela.linhas } : null,
    exemplos: Array.isArray(p.exemplos) ? p.exemplos.filter((x) => x?.en && x?.pt) : [],
    diaadia: Array.isArray(p.diaadia) ? p.diaadia.filter((x) => x?.en) : [],
    vocabulario: Array.isArray(p.vocabulario) ? p.vocabulario.filter((x) => x?.en && x?.pt) : [],
    erros: Array.isArray(p.erros) ? p.erros.filter((x) => x?.certo) : [],
    contraste: String(p.contraste ?? ''),
    pronuncia: String(p.pronuncia ?? ''),
    resumo: Array.isArray(p.resumo) ? p.resumo.map(String) : [],
    checklist: Array.isArray(p.checklist) ? p.checklist.map(String) : []
  };
}

async function lerErro(error) {
  try {
    const corpo = await error?.context?.json();
    if (corpo?.error) return corpo.error;
  } catch { /* ignora */ }
  return error?.message ?? 'Falha na chamada.';
}

async function gerarPartes(lessonId, onProgress) {
  const partes = {};
  let provedor = '';

  for (const passe of [1, 2, 3]) {
    onProgress('Parte ' + passe + '/3 em andamento...');
    const { data, error } = await supabase.functions.invoke('ai-teach', { body: { lessonId, pass: passe } });
    if (error) throw new Error('Parte ' + passe + ': ' + (await lerErro(error)));
    if (data?.error) throw new Error('Parte ' + passe + ': ' + data.error);
    Object.assign(partes, data.parte ?? {});
    provedor = data.provider + '/' + data.model;
  }

  return { aula: normalizar(partes), provedor };
}

export default function AulaIaCard({ licao, modulo, onSaved }) {
  const [busy, setBusy] = useState(false);
  const [erro, setErro] = useState('');
  const [aviso, setAviso] = useState('');
  const [preview, setPreview] = useState(null);
  const [progresso, setProgresso] = useState('');

  const temAula = Boolean(licao?.teach_content);

  async function gerar() {
    setBusy(true); setErro(''); setAviso(''); setPreview(null);
    try {
      const { aula, provedor } = await gerarPartes(licao.id, setProgresso);
      setPreview(aula);
      setAviso('Aula gerada por ' + provedor + '. Revise a contagem e salve.');
    } catch (e) {
      setErro(e?.message ?? 'Falha ao gerar.');
    } finally {
      setProgresso('');
      setBusy(false);
    }
  }

  async function salvar() {
    if (!preview) return;
    setBusy(true); setErro('');
    try {
      await saveLesson({ ...licao, teach_content: preview });
      setPreview(null);
      setAviso('Aula profunda salva. Ja aparece para todos os alunos.');
      await onSaved();
    } catch (e) {
      setErro(e?.message ?? 'Falha ao salvar.');
    } finally {
      setBusy(false);
    }
  }

  async function lote(forcar) {
    const todas = modulo?.lessons ?? [];
    const alvo = forcar ? todas : todas.filter((l) => !l.teach_content);

    if (!alvo.length) {
      setAviso('Todas as licoes deste modulo ja tem aula profunda. Use Regerar tudo para substituir.');
      return;
    }

    if (!window.confirm('Gerar aula profunda para ' + alvo.length + ' licoes? Cada licao usa 3 chamadas de API.')) return;

    setBusy(true); setErro(''); setAviso('');
    let feitos = 0;

    for (const l of alvo) {
      try {
        const { aula } = await gerarPartes(l.id, (msg) => setProgresso(l.title + ' — ' + msg));
        await saveLesson({ ...l, teach_content: aula });
        feitos += 1;
        setProgresso(feitos + '/' + alvo.length + ' concluidas');
      } catch (e) {
        setErro('Parou em ' + l.title + ': ' + (e?.message ?? 'erro'));
        break;
      }
    }

    setProgresso('');
    setAviso(feitos + ' aulas profundas criadas neste modulo.');
    await onSaved();
    setBusy(false);
  }

  if (!licao) return null;

  const faltam = (modulo?.lessons ?? []).filter((l) => !l.teach_content).length;

  return (
    <Card className="mt-4 border-emerald-300 p-4">
      <div className="flex items-center gap-2">
        <GraduationCap size={18} className="text-emerald-600" />
        <h2 className="font-extrabold text-slate-900">Aprofundar aula com IA</h2>
      </div>

      <p className="mt-2 text-sm text-slate-600">
        Gera a aula em 3 partes: regra e passos, exemplos e vocabulário, erros e fixação.
        Usa a chave do Google já configurada se você não cadastrou uma própria.
      </p>

      <div className="mt-3 flex flex-wrap gap-2">
        {temAula ? (
          <Badge className="bg-emerald-50 text-emerald-700">Esta lição já tem aula profunda</Badge>
        ) : (
          <Badge className="bg-amber-50 text-amber-700">Esta lição ainda está rasa</Badge>
        )}
        <Badge className="bg-slate-100 text-slate-600">{faltam} lições rasas neste módulo</Badge>
      </div>

      {aviso && <Alert variant="success" className="mt-3">{aviso}</Alert>}
      {erro && <Alert variant="error" className="mt-3">{erro}</Alert>}
      {progresso && <Alert variant="info" className="mt-3">{progresso}</Alert>}

      <div className="mt-4 flex flex-col gap-2 sm:flex-row">
        <Button variant="outline" disabled={busy} onClick={gerar}>
          {busy ? <Loader2 size={16} className="animate-spin" /> : <Wand2 size={16} />}
          {temAula ? 'Regerar esta lição' : 'Gerar aula desta lição'}
        </Button>
        <Button variant="outline" disabled={busy} onClick={() => lote(false)}>
          <Layers size={16} />
          Aprofundar as {faltam} rasas
        </Button>
        <Button variant="ghost" disabled={busy} onClick={() => lote(true)}>
          Regerar tudo
        </Button>
      </div>

      {preview && (
        <div className="mt-4 rounded-2xl border border-emerald-200 bg-emerald-50 p-4">
          <p className="text-xs font-bold uppercase text-emerald-700">Pré-visualização</p>
          <p className="mt-2 text-sm text-slate-700"><strong>Objetivo:</strong> {preview.objetivo}</p>
          <p className="mt-2 text-sm text-slate-700"><strong>Regra:</strong> {preview.regra}</p>
          {preview.formula && <p className="mt-2 font-mono text-sm font-bold text-blue-800">{preview.formula}</p>}
          <p className="mt-3 text-xs font-bold text-slate-600">
            {preview.exemplos.length} exemplos · {preview.erros.length} erros · {preview.diaadia.length} situações ·{' '}
            {preview.vocabulario.length} palavras · {preview.passos.length} passos ·{' '}
            {preview.tabela?.linhas?.length ?? 0} linhas de tabela · {preview.checklist.length} perguntas
          </p>
          <Button className="mt-4 w-full" disabled={busy} onClick={salvar}>
            <Save size={18} />
            Salvar aula profunda
          </Button>
        </div>
      )}
    </Card>
  );
}