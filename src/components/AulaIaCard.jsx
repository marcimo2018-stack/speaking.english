import { useState } from 'react';
import { GraduationCap, Loader2, Save, Wand2, Layers } from 'lucide-react';
import { Button, Card, Badge, Alert } from './ui.jsx';
import { supabase } from '../lib/supabase.js';
import { saveLesson } from '../lib/admin.js';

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
      const { data, error } = await supabase.functions.invoke('ai-teach', { body: { lessonId: licao.id } });
      if (error) throw new Error(error.message);
      if (data?.error) throw new Error(data.error);
      setPreview(data.teach_content);
      setAviso('Aula gerada por ' + data.provider + '/' + data.model + '. Revise e salve.');
    } catch (e) {
      setErro(e?.message ?? 'Falha ao gerar aula.');
    } finally {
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

  async function lote() {
    const alvo = (modulo?.lessons ?? []).filter((l) => !l.teach_content);
    if (!alvo.length) { setAviso('Todas as licoes deste modulo ja tem aula profunda.'); return; }
    if (!window.confirm('Gerar aula profunda para ' + alvo.length + ' licoes? Isso consome API e pode levar alguns minutos.')) return;

    setBusy(true); setErro(''); setAviso('');
    let feitos = 0;

    for (const l of alvo) {
      setProgresso('Gerando ' + (feitos + 1) + '/' + alvo.length + ': ' + l.title);
      try {
        const { data, error } = await supabase.functions.invoke('ai-teach', { body: { lessonId: l.id } });
        if (error || data?.error) throw new Error(error?.message ?? data.error);
        await saveLesson({ ...l, teach_content: data.teach_content });
        feitos += 1;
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

  return (
    <Card className="mt-4 border-emerald-300 p-4">
      <div className="flex items-center gap-2">
        <GraduationCap size={18} className="text-emerald-600" />
        <h2 className="font-extrabold text-slate-900">Aprofundar aula com IA</h2>
      </div>

      <p className="mt-2 text-sm text-slate-600">
        Gera a aula completa: objetivo, situação real, regra explicada, tabela de formas,
        10 exemplos traduzidos, erros de brasileiros, uso no dia a dia, contraste, pronúncia e resumo.
      </p>

      <div className="mt-3">
        {temAula ? (
          <Badge className="bg-emerald-50 text-emerald-700">Esta lição já tem aula profunda</Badge>
        ) : (
          <Badge className="bg-amber-50 text-amber-700">Esta lição ainda está rasa</Badge>
        )}
      </div>

      {aviso && <Alert variant="success" className="mt-3">{aviso}</Alert>}
      {erro && <Alert variant="error" className="mt-3">{erro}</Alert>}
      {progresso && <Alert variant="info" className="mt-3">{progresso}</Alert>}

      <div className="mt-4 flex flex-col gap-2 sm:flex-row">
        <Button variant="outline" disabled={busy} onClick={gerar}>
          {busy ? <Loader2 size={16} className="animate-spin" /> : <Wand2 size={16} />}
          Gerar aula desta lição
        </Button>
        <Button variant="outline" disabled={busy} onClick={lote}>
          <Layers size={16} />
          Aprofundar módulo inteiro
        </Button>
      </div>

      {preview && (
        <div className="mt-4 rounded-2xl border border-emerald-200 bg-emerald-50 p-4">
          <p className="text-xs font-bold uppercase text-emerald-700">Pré-visualização</p>
          <p className="mt-2 text-sm text-slate-700"><strong>Objetivo:</strong> {preview.objetivo}</p>
          <p className="mt-2 text-sm text-slate-700"><strong>Regra:</strong> {preview.regra}</p>
          {preview.formula && <p className="mt-2 font-mono text-sm font-bold text-blue-800">{preview.formula}</p>}
          <p className="mt-3 text-xs font-bold text-slate-600">
            {preview.exemplos?.length ?? 0} exemplos · {preview.erros?.length ?? 0} erros ·{' '}
            {preview.diaadia?.length ?? 0} situações · {preview.tabela?.linhas?.length ?? 0} linhas de tabela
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