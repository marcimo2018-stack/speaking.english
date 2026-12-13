import { useEffect, useMemo, useState } from 'react';
import {
  GraduationCap,
  LogOut,
  Loader2,
  Flame,
  Zap,
  BarChart3,
  MessageSquare,
  Repeat,
  Settings,
  Sun,
  Moon,
  Home
} from 'lucide-react';
import {
  isSupabaseConfigured,
  getLearningPath,
  getCurrentUser,
  onAuthChange,
  getGuestProfile,
  getProgressMap,
  saveExerciseProgress,
  signOutUser,
  getLearningState,
  saveLearningState
} from './lib/supabase.js';
import AuthScreen from './components/AuthScreen.jsx';
import PlacementScreen from './components/PlacementScreen.jsx';
import HomeScreen from './components/HomeScreen.jsx';
import LessonScreen from './components/LessonScreen.jsx';
import ExercisePlayer from './components/ExercisePlayer.jsx';
import StatsScreen from './components/StatsScreen.jsx';
import TutorScreen from './components/TutorScreen.jsx';
import ReviewScreen from './components/ReviewScreen.jsx';
import SettingsScreen from './components/SettingsScreen.jsx';
import { Button, Alert } from './components/ui.jsx';
import { computeStats, getReviewData } from './lib/utils.js';
import { initTheme, saveTheme } from './lib/theme.js';
import { checkIsAdmin } from './lib/admin.js';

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
    window.localStorage.removeItem('english_ai_learning_state');
    window.localStorage.removeItem('english_ai_current_level');
  } catch {
    // silencioso
  }
}

function storeCurrentLevel(level) {
  try {
    window.localStorage.setItem('english_ai_current_level', level || 'a1');
  } catch {
    // ignora
  }
}

function exploreKey(profileId) {
  return 'english_ai_explore_' + profileId;
}

import ErrorBoundary from './components/ErrorBoundary.jsx';
import SetPassword from './components/SetPassword.jsx';
import RoleplayScreen from './components/RoleplayScreen.jsx';

export default function App() {
  const [profile, setProfile] = useState(null);
  const [authLoading, setAuthLoading] = useState(true);

  const [modules, setModules] = useState([]);
  const [modulesLoading, setModulesLoading] = useState(false);
  const [modulesError, setModulesError] = useState('');

  const [progressMap, setProgressMap] = useState({});
  const [learningState, setLearningState] = useState(null);
  const [exploreMode, setExploreMode] = useState(false);

  const [selectedLessonId, setSelectedLessonId] = useState(null);
  const [exerciseIndex, setExerciseIndex] = useState(null);
  const [screen, setScreen] = useState('home');
  const [theme, setTheme] = useState(() => initTheme());
  const [isAdmin, setIsAdmin] = useState(false);
  const [mostrarSenha, setMostrarSenha] = useState(false);

  useEffect(() => {
    try {
      if (!profile?.id) return;
      const chave = 'english_ai_precisa_senha_' + profile.id;
      if (window.sessionStorage.getItem('english_ai_chegada_link') === '1') {
        window.localStorage.setItem(chave, '1');
        window.sessionStorage.removeItem('english_ai_chegada_link');
      }
      setMostrarSenha(window.localStorage.getItem(chave) === '1');
    } catch { /* ignora */ }
  }, [profile?.id]);

  function toggleTheme() {
    const next = theme === 'dark' ? 'light' : 'dark';
    setTheme(next);
    saveTheme(next);
  }

  useEffect(() => {
    let unsubscribe;

    async function init() {
      setAuthLoading(true);
      const storedGuest = getStoredGuestProfile();

      if (isSupabaseConfigured) {
        try {
          const user = await getCurrentUser();
          if (user) setProfile(mapSupabaseUser(user));
          else if (storedGuest) setProfile(storedGuest);
        } catch {
          if (storedGuest) setProfile(storedGuest);
        }

        const authListener = onAuthChange((event, session) => {
          if (session?.user) setProfile(mapSupabaseUser(session.user));
          else setProfile(getStoredGuestProfile());
        });

        unsubscribe = authListener?.data?.subscription?.unsubscribe;
      } else if (storedGuest) {
        setProfile(storedGuest);
      }

      setAuthLoading(false);
    }

    init();
    return () => { if (unsubscribe) unsubscribe(); };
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

        const [learningPath, progress, state] = await Promise.all([
          getLearningPath(),
          getProgressMap(profile),
          getLearningState(profile)
        ]);

        setModules(learningPath);
        setProgressMap(progress);
        setLearningState(state);
        storeCurrentLevel(state?.cefr_level);

        try {
          setExploreMode(window.localStorage.getItem(exploreKey(profile.id)) === '1');
        } catch {
          setExploreMode(false);
        }

        const admin = profile.is_guest ? false : await checkIsAdmin(profile.id);
        setIsAdmin(admin);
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
  const stats = useMemo(() => computeStats(progressMap, modules), [progressMap, modules]);
  const reviewData = useMemo(() => getReviewData(modules, progressMap), [modules, progressMap]);

  async function handleSaveProgress({ exerciseId, score, completed, lastResult }) {
    if (!profile) throw new Error('Nenhum perfil ativo.');
    await saveExerciseProgress({ profile, exerciseId, score, completed, lastResult });
    const updated = await getProgressMap(profile);
    setProgressMap(updated);
  }

  async function handlePlacementComplete(state) {
    const saved = await saveLearningState(profile, state);
    setLearningState(saved);
    storeCurrentLevel(saved?.cefr_level);
  }

  async function handleChangeLevel(level) {
    const saved = await saveLearningState(profile, { ...learningState, cefr_level: level });
    setLearningState(saved);
    storeCurrentLevel(level);
  }

  async function handleRedoPlacement() {
    const saved = await saveLearningState(profile, { ...learningState, placement_completed: false });
    setLearningState(saved);
    goHome();
  }

  function toggleExplore() {
    const next = !exploreMode;
    setExploreMode(next);

    try {
      if (profile) window.localStorage.setItem(exploreKey(profile.id), next ? '1' : '0');
    } catch {
      // ignora
    }
  }

  async function handleSignOut() {
    try {
      if (!profile?.is_guest && isSupabaseConfigured) await signOutUser();
    } catch {
      // continua saindo localmente
    }

    clearLocalProfile();
    setProfile(null);
    setSelectedLessonId(null);
    setExerciseIndex(null);
    setScreen('home');
    setExploreMode(false);
    setModules([]);
    setProgressMap({});
    setLearningState(null);
  }

  function handleSelectLesson(lessonId, index) {
    setScreen('home');
    setSelectedLessonId(lessonId);
    setExerciseIndex(index ?? null);
  }

  function goHome() {
    setScreen('home');
    setSelectedLessonId(null);
    setExerciseIndex(null);
  }

  function openScreen(name) {
    setScreen(name);
    setSelectedLessonId(null);
    setExerciseIndex(null);
  }

  if (authLoading) {
    return (
      <div className="flex min-h-full items-center justify-center">
        <div className="flex flex-col items-center gap-3 text-slate-600">
          <Loader2 className="animate-spin" size={32} />
          <p className="font-medium">Carregando Speaking English...</p>
        </div>
      </div>
    );
  }

  if (!profile) {
    return (
      <AuthScreen
        onProfile={setProfile}
        onGuest={() => setProfile(getGuestProfile())}
      />
    );
  }

  if (mostrarSenha) return <SetPassword userId={profile?.id} onDone={() => { try { window.localStorage.removeItem('english_ai_precisa_senha_' + profile?.id); } catch { /* ignora */ } setMostrarSenha(false); }} />;

  return (
    <div className="min-h-full">
      <header className="sticky top-0 z-20 border-b border-slate-200 bg-white/95 backdrop-blur">
        <div className="mx-auto flex w-full max-w-6xl items-center justify-between gap-2 px-4 py-3">
          <button className="flex items-center gap-2 text-left" onClick={goHome}>
            <span className="flex h-10 w-10 items-center justify-center rounded-2xl bg-gradient-to-br from-blue-600 to-violet-600 text-white shadow-sm">
              <img src="/logo-bandeiras.svg" alt="Speaking English" className="h-8 w-8 rounded-xl" />
            </span>
            <span className="hidden sm:block">
              <span className="block text-base font-extrabold leading-5 text-slate-900">Speaking English</span>
              <span className="block text-xs font-medium text-slate-500">
                {profile.is_guest ? 'Modo visitante' : profile.email}
              </span>
            </span>
          </button>

          <div className="flex items-center gap-1">
            <span className="hidden md:inline-flex items-center gap-1 rounded-full bg-amber-50 px-3 py-1 text-xs font-bold text-amber-600">
              <Flame size={14} />
              {stats.streak}
            </span>
            <span className="hidden md:inline-flex items-center gap-1 rounded-full bg-blue-50 px-3 py-1 text-xs font-bold text-blue-600">
              <Zap size={14} />
              {stats.xp} XP
            </span>

            <Button variant="ghost" size="sm" onClick={() => openScreen('review')}>
              <Repeat size={16} />
              <span className="hidden sm:inline">Revisar</span>
              {reviewData.due.length > 0 && (
                <span className="ml-1 rounded-full bg-rose-500 px-1.5 py-0.5 text-[10px] font-bold text-white">
                  {reviewData.due.length}
                </span>
              )}
            </Button>

            <Button variant="ghost" size="sm" onClick={() => openScreen('tutor')}>
              <MessageSquare size={16} />
              <span className="hidden sm:inline">Tutor</span>
            </Button>

            <Button variant="ghost" size="sm" onClick={() => openScreen('stats')}>
              <BarChart3 size={16} />
              <span className="hidden sm:inline">Estatísticas</span>
            </Button>

            <Button variant="ghost" size="sm" onClick={toggleTheme}>
              {theme === 'dark' ? <Sun size={16} /> : <Moon size={16} />}
            </Button>

            <Button variant="ghost" size="sm" onClick={() => openScreen('settings')}>
              <Settings size={16} />
            </Button>

            <Button variant="ghost" size="sm" onClick={handleSignOut}>
              <LogOut size={16} />
            </Button>
          </div>
        </div>
      </header>

      <main className="mx-auto w-full max-w-6xl px-4 pb-16 pt-4">
      {screen === 'exercise' && (
        <div className="mb-4">
          <Button variant="ghost" size="sm" onClick={() => setScreen('home')}>
            Sair para o menu
          </Button>
        </div>
      )}

      <ErrorBoundary onHome={() => setScreen('home')}>
        {modulesLoading ? (
          <div className="flex min-h-[50vh] items-center justify-center">
            <div className="flex flex-col items-center gap-3 text-slate-600">
              <Loader2 className="animate-spin" size={30} />
              <p className="font-medium">Carregando trilhas...</p>
            </div>
          </div>
        ) : modulesError ? (
          <Alert variant="error" className="mt-8">{modulesError}</Alert>
        ) : !learningState?.placement_completed ? (
          <PlacementScreen onComplete={handlePlacementComplete} />
        ) : screen === 'settings' ? (
          <SettingsScreen
            profile={profile}
            learningState={learningState}
            exploreMode={isAdmin || exploreMode}
            isAdmin={isAdmin}
            onToggleExplore={toggleExplore}
            onChangeLevel={handleChangeLevel}
            onRedoPlacement={handleRedoPlacement}
            onBack={goHome}
          />
        ) : screen === 'review' ? (
          <ReviewScreen
            modules={modules}
            progressMap={progressMap}
            onBack={goHome}
            saveProgress={handleSaveProgress}
          />
        ) : screen === 'tutor' ? (
          <TutorScreen
            profile={profile}
            learningState={learningState}
            modules={modules}
            progressMap={progressMap}
            currentLesson={selectedLesson}
            onBack={goHome}
          />
        ) : screen === 'roleplay' ? (
          <RoleplayScreen onBack={() => setScreen('home')} profile={profile} learningState={learningState} />
        ) : screen === 'stats' ? (
          <StatsScreen
            modules={modules}
            progressMap={progressMap}
            learningState={learningState}
            onBack={goHome}
          />
        ) : exercise ? (
          <ExercisePlayer key={exerciseIndex} 
            exercise={exercise}
            lessonTitle={selectedLesson.title}
            hasNext={exerciseIndex < selectedLesson.exercises.length - 1}
            onBack={() => setExerciseIndex(null)}
            onNext={() => setExerciseIndex((current) => current + 1)}
          onSkip={() => setExerciseIndex((c) => (c + 1 < (selectedLesson?.exercises?.length ?? 0) ? c + 1 : null))}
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
            profile={profile}
            learningState={learningState}
            exploreMode={isAdmin || exploreMode}
            isAdmin={isAdmin}
            onSelectLesson={handleSelectLesson}
            onRoleplay={() => setScreen('roleplay')}
          />
        )}
      </ErrorBoundary>
      </main>
      {screen !== 'home' && (
        <button
          onClick={() => setScreen('home')}
          aria-label="Ir para o inicio"
          className="fab-inicio fixed bottom-24 right-4 z-50 flex h-14 w-14 items-center justify-center rounded-full bg-blue-600 text-white shadow-xl transition active:scale-95 sm:bottom-6"
        >
          <Home size={22} />
        </button>
      )}
    </div>
  );
}