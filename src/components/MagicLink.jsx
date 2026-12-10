import { useState } from 'react';
import { Mail, Loader2, CheckCircle2 } from 'lucide-react';
import { supabase } from '../lib/supabase.js';

export default function MagicLink() {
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

    const { error } = await supabase.auth.signInWithOtp({
      email: alvo,
      options: { emailRedirectTo: window.location.origin }
    });

    setCarregando(false);
    if (error) setErro(error.message);
    else setEnviado(true);
  }

  if (enviado) {
    return (
      <div className="rounded-2xl border border-emerald-200 bg-emerald-50 p-4">
        <p className="flex items-center gap-2 text-sm font-extrabold text-emerald-800">
          <CheckCircle2 size={18} /> Link enviado!
        </p>
        <p className="mt-1 text-sm text-emerald-700">
          Abra o e-mail <strong>{email}</strong> e clique no link para entrar. Confira também a caixa de spam.
        </p>
      </div>
    );
  }

  return (
    <form onSubmit={enviar} className="space-y-2">
      <div className="flex items-center gap-2 rounded-2xl border border-slate-300 bg-white px-3 py-2">
        <Mail size={16} className="shrink-0 text-slate-400" />
        <input
          type="email"
          required
          value={email}
          onChange={(e) => setEmail(e.target.value)}
          placeholder="seu@email.com (Gmail, Outlook...)"
          className="w-full bg-transparent text-sm outline-none placeholder:text-slate-400"
        />
      </div>
      <button
        type="submit"
        disabled={carregando}
        className="flex w-full items-center justify-center gap-2 rounded-2xl bg-slate-900 px-4 py-3 text-sm font-extrabold text-white transition hover:bg-slate-800 active:scale-[0.99] disabled:opacity-60"
      >
        {carregando ? <Loader2 size={16} className="animate-spin" /> : <Mail size={16} />}
        Entrar com link no e-mail
      </button>
      {erro && <p className="text-xs font-bold text-rose-600">{erro}</p>}
    </form>
  );
}