import { useState } from 'react';
import { KeyRound, Loader2, CheckCircle2, X } from 'lucide-react';
import { Button, Card } from './ui.jsx';
import { supabase } from '../lib/supabase.js';

export default function SetPassword({ onDone, userId }) {
  const [senha, setSenha] = useState('');
  const [confirma, setConfirma] = useState('');
  const [carregando, setCarregando] = useState(false);
  const [erro, setErro] = useState('');
  const [ok, setOk] = useState(false);

  async function salvar(e) {
    e.preventDefault();
    if (senha.length < 6) { setErro('A senha precisa de pelo menos 6 caracteres.'); return; }
    if (senha !== confirma) { setErro('As senhas não conferem.'); return; }

    setCarregando(true);
    setErro('');
    const { error } = await supabase.auth.updateUser({ password: senha });
    setCarregando(false);

    if (error) { setErro(error.message); return; }
    try {
      window.localStorage.setItem('english_ai_senha_ok', '1');
      if (userId) window.localStorage.removeItem('english_ai_precisa_senha_' + userId);
    } catch { /* ignora */ }
    setOk(true);
    setTimeout(() => onDone?.(), 1600);
  }

  return (
    <div className="fixed inset-0 z-[70] flex items-end justify-center bg-slate-950/60 p-4 sm:items-center">
      <Card className="w-full max-w-md p-5">
        <div className="flex items-center justify-between">
          <h3 className="flex items-center gap-2 text-lg font-extrabold text-slate-900">
            <KeyRound size={20} className="text-blue-600" />
            Defina sua senha
          </h3>
          <Button variant="ghost" size="sm" onClick={() => onDone?.()}><X size={16} /></Button>
        </div>

        {ok ? (
          <p className="mt-4 flex items-center gap-2 text-sm font-bold text-emerald-700">
            <CheckCircle2 size={18} /> Senha salva! Nos próximos acessos use e-mail e senha.
          </p>
        ) : (
          <form onSubmit={salvar} className="mt-4 space-y-3">
            <p className="text-sm text-slate-600">
              Você entrou pelo link do e-mail. Crie uma senha para entrar mais rápido nas próximas vezes.
            </p>
            <input
              type="password"
              value={senha}
              onChange={(e) => setSenha(e.target.value)}
              placeholder="Nova senha (mínimo 6 caracteres)"
              className="w-full rounded-xl border border-slate-300 px-3 py-2 text-sm outline-none focus:border-blue-500"
            />
            <input
              type="password"
              value={confirma}
              onChange={(e) => setConfirma(e.target.value)}
              placeholder="Repita a senha"
              className="w-full rounded-xl border border-slate-300 px-3 py-2 text-sm outline-none focus:border-blue-500"
            />
            {erro && <p className="text-xs font-bold text-rose-600">{erro}</p>}
            <Button type="submit" className="w-full" disabled={carregando}>
              {carregando ? <Loader2 size={16} className="animate-spin" /> : <KeyRound size={16} />}
              Salvar senha
            </Button>
            <button type="button" onClick={() => onDone?.()} className="w-full text-xs font-bold text-slate-500">
              Agora não
            </button>
          </form>
        )}
      </Card>
    </div>
  );
}