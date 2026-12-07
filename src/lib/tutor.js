import { supabase } from './supabase.js';

async function extractFunctionError(error, fallback) {
  let message = error?.message ?? fallback;

  try {
    const body = await error?.context?.json();
    if (body?.error) message = body.error;
  } catch {
    // ignora
  }

  return message;
}

export async function askTutor({ message, context, history }) {
  if (!supabase) {
    throw new Error('Supabase não configurado.');
  }

  const { data, error } = await supabase.functions.invoke('tutor', {
    body: {
      message,
      context,
      history
    }
  });

  if (error) {
    throw new Error(await extractFunctionError(error, 'Erro ao falar com o Tutor IA.'));
  }

  return data?.reply ?? '';
}
