import { useEffect, useMemo, useState } from 'react';
import { GraduationCap, LogOut, Loader2 } from 'lucide-react';
import {
  isSupabaseConfigured,
  getLearningPath,
  getCurrentUser,
  onAuthChange,
  getGuestProfile,
  getProgressMap,
  saveExerciseProgress,
  signOutUser
} from './lib/supabase.js';
import AuthScreen from './components/AuthScreen.jsx';
import HomeScreen from './components/HomeScreen.jsx';
import LessonScreen from './components/LessonScreen.jsx';
import ExercisePlayer from './components/ExercisePlayer.jsx';
import { Button } from './components/ui.jsx';

function mapSupabaseUser(user) {
  return {
    id: user.id,
    is_guest: false,
    name: user.user_metadata?.name || user.email?.split('@')[0] || 'Aluno',
    email: user.email
  };
}

function getStoredGuestProfile() {
  try {
    const raw = window.localStorage.getItem('english_ai_guest_profile');
    return raw ? JSON.parse(raw) : null;
  } catch {
    return null;
  }
}

function clearLocalProfile() {
  try {
    window.localStorage.removeItem('english_ai_guest_profile');
    window.localStorage.removeItem('english_ai_guest_progress');
  } catch {
    // silencioso
  }
}

export default function App() {
  const [profile, setProfile] = useState(null);
  const [authLoading, setAuthLoading] = useState(true);

  const [modules, setModules] = useState([]);
  const [modulesLoading, setModulesLoading] = useState(false);
  const [modulesError, setModulesError] = useState('');

  const [progressMap, setProgressMap] = useState({});

  const [selectedLessonId, setSelectedLessonId] = useState(null);
  const [exerciseIndex, setExerciseIndex] = useState(null);

  useEffect(() => {
    let unsubscribe;

    async function init() {
      setAuthLoading(true);

      const storedGuest = getStoredGuestProfile();

      if (isSupabaseConfigured) {
        try {
          const user = await getCurrentUser();

          if (user) {
            setProfile(mapSupabaseUser(user));
          } else if (storedGuest) {
            setProfile(storedGuest);
          }
        } catch {
          if (storedGuest) {
            setProfile(storedGuest);
          }
        }

        const authListener = onAuthChange((event, session) => {
          if (session?.user) {
            setProfile(mapSupabaseUser(session.user));
          } else {
            const guest = getStoredGuestProfile();
            setProfile(guest);
          }
        });

        unsubscribe = authListener?.data?.subscription?.unsubscribe;
      } else if (storedGuest) {
        setProfile(storedGuest);
      }

      setAuthLoading(false);
    }

    init();

    return () => {
      if (unsubscribe) unsubscribe();
    };
  }, []);

  useEffect(() => {
    async function loadContent() {
      if (!profile) return;

      setModulesLoading(true);
      setModulesError('');

      try {
        if (!isSupabaseConfigured) {
          throw new Error('Configure o Supabase no arquivo .env para carregar as trilhas.');
        }

        const [learningPath, progress] = await Promise.all([
          getLearningPath(),
          getProgressMap(profile)
        ]);

        setModules(learningPath);
        setProgressMap(progress);
      } catch (error) {
        setModulesError(error?.message ?? 'Erro ao carregar conteúdo.');
      } finally {
        setModulesLoading(false);
      }
    }

    loadContent();
  }, [profile?.id, profile?.is_guest]);

  const selectedLesson = useMemo(() => {
    for (const module of modules) {
      const lesson = module.lessons.find((item) => item.id === selectedLessonId);
      if (lesson) return lesson;
    }

    return null;
  }, [modules, selectedLessonId]);

  const exercise = selectedLesson?.exercises?.[exerciseIndex] ?? null;

  async function handleSaveProgress({ exerciseId, score, completed, lastResult }) {
    if (!profile) {
      throw new Error('Nenhum perfil ativo.');
    }

    await saveExerciseProgress({
      profile,
      exerciseId,
      score,
      completed,
      lastResult
    });

    const updated = await getProgressMap(profile);
    setProgressMap(updated);
  }

  async function handleSignOut() {
    try {
      if (!profile?.is_guest && isSupabaseConfigured) {
        await signOutUser();
      }
    } catch {
      // continua saindo localmente
    }

    clearLocalProfile();
    setProfile(null);
    setSelectedLessonId(null);
    setExerciseIndex(null);
    setModules([]);
    setProgressMap({});
  }

  if (authLoading) {
    return (
      <div className="flex min-h-full items-center justify-center bg-slate-50">
        <div className="flex flex-col items-center gap-3 text-slate-600">
          <Loader2 className="animate-spin" size={32} />
          <p className="font-medium">Carregando English AI...</p>
        </div>
      </div>
    );
  }

  if (!profile) {
    return (
      <AuthScreen
        onProfile={setProfile}
        onGuest={() => {
          const guest = getGuestProfile();
          setProfile(guest);
        }}
      />
    );
  }

  return (
    <div className="min-h-full bg-slate-50">
      <header className="sticky top-0 z-20 border-b border-slate-200 bg-white/95 backdrop-blur">
        <div className="mx-auto flex w-full max-w-6xl items-center justify-between gap-3 px-4 py-3">
          <button
            className="flex items-center gap-2 text-left"
            onClick={() => {
              setSelectedLessonId(null);
              setExerciseIndex(null);
            }}
          >
            <span className="flex h-10 w-10 items-center justify-center rounded-2xl bg-blue-600 text-white shadow-sm">
              <GraduationCap size={20} />
            </span>
            <span>
              <span className="block text-base font-extrabold leading-5 text-slate-900">
                English AI
              </span>
              <span className="block text-xs font-medium text-slate-500">
                {profile.is_guest ? 'Modo visitante' : profile.email}
              </span>
            </span>
          </button>

          <Button variant="ghost" size="sm" onClick={handleSignOut}>
            <LogOut size={16} />
            Sair
          </Button>
        </div>
      </header>

      <main className="mx-auto w-full max-w-6xl px-4 pb-16 pt-4">
        {exercise ? (
          <ExercisePlayer
            exercise={exercise}
            lessonTitle={selectedLesson.title}
            hasNext={exerciseIndex < selectedLesson.exercises.length - 1}
            onBack={() => setExerciseIndex(null)}
            onNext={() => setExerciseIndex((current) => current + 1)}
            saveProgress={handleSaveProgress}
          />
        ) : selectedLesson ? (
          <LessonScreen
            lesson={selectedLesson}
            progressMap={progressMap}
            onBack={() => setSelectedLessonId(null)}
            onStartExercise={(index) => setExerciseIndex(index)}
          />
        ) : (
          <HomeScreen
            modules={modules}
            loading={modulesLoading}
            error={modulesError}
            progressMap={progressMap}
            onSelectLesson={(lessonId) => {
              setSelectedLessonId(lessonId);
              setExerciseIndex(null);
            }}
          />
        )}
      </main>
    </div>
  );
}
