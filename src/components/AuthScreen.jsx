import { supabase } from '../lib/supabase.js';
import { useState } from 'react';
import { GraduationCap, Mail, Lock, Sparkles } from 'lucide-react';
import {
  isSupabaseConfigured,
  signInWithEmail,
  signUpWithEmail
} from '../lib/supabase.js';
import { Alert, Button, Card } from './ui.jsx';

function createProfileFromUser(user) {
  return {
    id: user.id,
    is_guest: false,
    name: user.user_metadata?.name || user.email?.split('@')[0] || 'Aluno',
    email: user.email
  };
}

export default function AuthScreen({ onProfile, onGuest }) {
  const [mode, setMode] = useState('login');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');
  const [info, setInfo] = useState('');

  async function handleSubmit(event) {
    event.preventDefault();

    if (!isSupabaseConfigured) {
      setError('Configure o Supabase no arquivo .env para usar login com e-mail.');
      return;
    }

    setLoading(true);
    setError('');
    setInfo('');

    try {
      const data =
        mode === 'login'
          ? await signInWithEmail(email, password)
          : await signUpWithEmail(email, password);

      if (data.user && !data.session) {
        setInfo('Cadastro realizado. Verifique seu e-mail para confirmar e depois faça login.');
        return;
      }

      if (data.user) {
        onProfile(createProfileFromUser(data.user));
      }
    } catch (authError) {
      setError(authError?.message ?? 'Não foi possível autenticar.');
    } finally {
      setLoading(false);
    }
  }

  return (
    <div className="flex min-h-full items-center justify-center bg-slate-50 px-4 py-8">
      <div className="w-full max-w-md">
        <div className="mb-6 flex flex-col items-center text-center">
          <span className="mb-3 flex h-16 w-16 items-center justify-center rounded-[1.4rem] bg-blue-600 text-white shadow-lg">
            <img src="/logo-bandeiras.svg" alt="Speaking English" className="h-8 w-8 rounded-xl" />
          </span>
          <h1 className="text-3xl font-extrabold text-slate-900">Speaking English</h1>
          <p className="mt-2 max-w-sm text-sm text-slate-600">
            Aprenda inglês com gramática simples, conversação prática, ditado e avaliação de pronúncia com IA.
          </p>
        </div>

        <Card className="p-5">
          <div className="mb-5 grid grid-cols-2 gap-2 rounded-2xl bg-slate-100 p-1">
            <button
              className={`rounded-xl px-3 py-2 text-sm font-bold transition ${
                mode === 'login' ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-500'
              }`}
              onClick={() => {
                setMode('login');
                setError('');
                setInfo('');
              }}
            >
              Entrar
            </button>
            <button
              className={`rounded-xl px-3 py-2 text-sm font-bold transition ${
                mode === 'register' ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-500'
              }`}
              onClick={() => {
                setMode('register');
                setError('');
                setInfo('');
              }}
            >
              Criar conta
            </button>
          </div>

          {!isSupabaseConfigured && (
            <Alert variant="warning" className="mb-4">
              O Supabase ainda não está configurado. Preencha VITE_SUPABASE_URL e
              VITE_SUPABASE_ANON_KEY no arquivo .env para habilitar login com e-mail.
              Você ainda pode testar no modo visitante.
            </Alert>
          )}

          {error && (
            <Alert variant="error" className="mb-4">
              {error}
            </Alert>
          )}

          {info && (
            <Alert variant="success" className="mb-4">
              {info}
            </Alert>
          )}

                <button
        type="button"
        onClick={async () => {
          try {
            const { data, error } = await supabase.auth.signInWithOAuth({
              provider: 'google',
              options: { redirectTo: window.location.origin, queryParams: { prompt: 'select_account' } }
            });
            if (error) { console.log('GOOGLE erro:', error); window.alert('Google: ' + error.message); return; }
            if (data?.url) window.location.href = data.url;
          } catch (e) {
            console.log('GOOGLE falha:', e);
            window.alert('Falha ao abrir o Google: ' + (e?.message ?? e));
          }
        }}
        className="flex w-full items-center justify-center gap-3 rounded-2xl border border-slate-300 bg-white px-4 py-3 text-sm font-extrabold text-slate-800 shadow-sm transition hover:bg-slate-50 active:scale-[0.99]"
      >
        <svg width="18" height="18" viewBox="0 0 48 48" aria-hidden="true">
          <path fill="#FFC107" d="M43.6 20.1H42V20H24v8h11.3C33.7 32.7 29.3 36 24 36c-6.6 0-12-5.4-12-12s5.4-12 12-12c3.1 0 5.9 1.2 8 3l5.7-5.7C34.3 6.1 29.4 4 24 4 13 4 4 13 4 24s9 20 20 20 20-9 20-20c0-1.3-.1-2.6-.4-3.9z"/>
          <path fill="#FF3D00" d="M6.3 14.7l6.6 4.8C14.7 15.1 19 12 24 12c3.1 0 5.9 1.2 8 3l5.7-5.7C34.3 6.1 29.4 4 24 4 16.3 4 9.7 8.3 6.3 14.7z"/>
          <path fill="#4CAF50" d="M24 44c5.2 0 9.9-2 13.4-5.2l-6.2-5.2C29.2 35.1 26.7 36 24 36c-5.3 0-9.7-3.4-11.3-8l-6.5 5C9.5 39.6 16.2 44 24 44z"/>
          <path fill="#1976D2" d="M43.6 20.1H42V20H24v8h11.3c-.8 2.2-2.2 4.1-4.1 5.5l6.2 5.2C36.9 39.2 44 34 44 24c0-1.3-.1-2.6-.4-3.9z"/>
        </svg>
        Continuar com Google
      </button>

      <div className="my-4 flex items-center gap-3 text-xs font-bold text-slate-400">
        <span className="h-px flex-1 bg-slate-200" />
        ou com e-mail
        <span className="h-px flex-1 bg-slate-200" />
      </div>
<form onSubmit={handleSubmit} className="space-y-3">
            <label className="block">
              <span className="mb-1 block text-sm font-semibold text-slate-700">E-mail</span>
              <div className="relative">
                <Mail
                  size={18}
                  className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-slate-400"
                />
                <input
                  type="email"
                  required={isSupabaseConfigured}
                  value={email}
                  onChange={(event) => setEmail(event.target.value)}
                  className="w-full rounded-2xl border border-slate-300 bg-white py-3 pl-10 pr-3 text-slate-900 outline-none transition focus:border-blue-500 focus:ring-2 focus:ring-blue-200"
                  placeholder="seuemail@exemplo.com"
                />
              </div>
            </label>

            <label className="block">
              <span className="mb-1 block text-sm font-semibold text-slate-700">Senha</span>
              <div className="relative">
                <Lock
                  size={18}
                  className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-slate-400"
                />
                <input
                  type="password"
                  minLength={6}
                  required={isSupabaseConfigured}
                  value={password}
                  onChange={(event) => setPassword(event.target.value)}
                  className="w-full rounded-2xl border border-slate-300 bg-white py-3 pl-10 pr-3 text-slate-900 outline-none transition focus:border-blue-500 focus:ring-2 focus:ring-blue-200"
                  placeholder="Mínimo de 6 caracteres"
                />
              </div>
            </label>

            <Button type="submit" className="w-full" disabled={loading || !isSupabaseConfigured}>
              {loading ? 'Aguarde...' : mode === 'login' ? 'Entrar' : 'Criar conta'}
            </Button>
          </form>

          <div className="my-5 flex items-center gap-3">
            <span className="h-px flex-1 bg-slate-200" />
            <span className="text-xs font-bold uppercase text-slate-400">ou</span>
            <span className="h-px flex-1 bg-slate-200" />
          </div>

          <Button variant="outline" className="w-full" onClick={onGuest}>
            <Sparkles size={18} />
            Testar como visitante
          </Button>
        </Card>
      </div>
    </div>
  );
}
