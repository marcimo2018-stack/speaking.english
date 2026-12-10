import { useState } from 'react';
import { LifeBuoy, Loader2, CheckCircle2 } from 'lucide-react';
import { supabase } from '../lib/supabase.js';

export default function ForgotPassword() {
  const [email, setEmail] = useState('');
  const [enviado, setEnviado] = useState(false);
  const [carregando, setCarregando] = useState(false);
  const [erro, setErro] = useState('');

  async function enviar(e) {
    e.preventDefault();
    const alvo = email.trim();
    if (!alvo || carregando) return;
    setCarregando(true);
    setErro('');
    const { error } = await supabase.auth.resetPasswordForEmail(alvo, {
      redirectTo: window.location.origin
    });
    setCarregando(false);
    if (error) setErro(error.message);
    else setEnviado(true);
  }

  if (enviado) {
    return (
      <p className="flex items-center gap-2 rounded-2xl border border-emerald-200 bg-emerald-50 p-3 text-sm font-bold text-emerald-800">
        <CheckCircle2 size={16} /> Link de recuperação enviado. Abra o e-mail e clique para criar uma nova senha.
      </p>
    );
  }

  return (
    <form onSubmit={enviar} className="space-y-2">
      <div className="flex items-center gap-2 rounded-2xl border border-slate-300 bg-white px-3 py-2">
        <LifeBuoy size={16} className="shrink-0 text-slate-400" />
        <input
          type="email"
          required
          value={email}
          onChange={(e) => setEmail(e.target.value)}
          placeholder="E-mail para recuperar a senha"
          className="w-full bg-transparent text-sm outline-none placeholder:text-slate-400"
        />
      </div>
      <button
        type="submit"
        disabled={carregando}
        className="flex w-full items-center justify-center gap-2 rounded-2xl border border-slate-300 bg-white px-4 py-2 text-sm font-extrabold text-slate-700 transition hover:bg-slate-50 disabled:opacity-60"
      >
        {carregando ? <Loader2 size={16} className="animate-spin" /> : <LifeBuoy size={16} />}
        Esqueci minha senha
      </button>
      {erro && <p className="text-xs font-bold text-rose-600">{erro}</p>}
    </form>
  );
}