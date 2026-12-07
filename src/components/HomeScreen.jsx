import { BookOpen, MessageCircle, ChevronRight, Loader2 } from 'lucide-react';
import { Alert, Card, Badge, ProgressBar } from './ui.jsx';
import { getLessonProgress } from '../lib/utils.js';

export default function HomeScreen({
  modules,
  loading,
  error,
  progressMap,
  onSelectLesson
}) {
  if (loading) {
    return (
      <div className="flex min-h-[50vh] items-center justify-center">
        <div className="flex flex-col items-center gap-3 text-slate-600">
          <Loader2 className="animate-spin" size={30} />
          <p className="font-medium">Carregando trilhas...</p>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <Alert variant="error" className="mt-8">
        {error}
      </Alert>
    );
  }

  if (!modules.length) {
    return (
      <Alert variant="warning" className="mt-8">
        Nenhuma trilha encontrada. Execute o script SQL no Supabase para popular o banco.
      </Alert>
    );
  }

  return (
    <div className="space-y-8">
      {modules.map((module) => {
        const isConversation = module.track === 'conversation';

        return (
          <section key={module.id}>
            <div className="mb-3 flex items-center gap-3">
              <span
                className={`flex h-12 w-12 items-center justify-center rounded-2xl text-white shadow-sm ${
                  isConversation ? 'bg-violet-600' : 'bg-blue-600'
                }`}
              >
                {isConversation ? <MessageCircle size={22} /> : <BookOpen size={22} />}
              </span>
              <div>
                <h2 className="text-xl font-extrabold text-slate-900">{module.title}</h2>
                <p className="text-sm text-slate-500">{module.description}</p>
              </div>
            </div>

            <div className="grid gap-4 md:grid-cols-2">
              {module.lessons.map((lesson) => {
                const lessonProgress = getLessonProgress(lesson, progressMap);

                return (
                  <Card key={lesson.id} className="p-4">
                    <button
                      className="w-full text-left"
                      onClick={() => onSelectLesson(lesson.id)}
                    >
                      <div className="flex items-start justify-between gap-3">
                        <div>
                          <Badge className={isConversation ? 'bg-violet-50 text-violet-700' : ''}>
                            Lição {lesson.position}
                          </Badge>
                          <h3 className="mt-3 text-lg font-bold text-slate-900">
                            {lesson.title}
                          </h3>
                          <p className="mt-1 text-sm text-slate-500">{lesson.description}</p>
                        </div>
                        <ChevronRight className="mt-1 shrink-0 text-slate-400" size={20} />
                      </div>

                      <div className="mt-4">
                        <div className="mb-2 flex items-center justify-between text-xs font-semibold text-slate-500">
                          <span>
                            {lessonProgress.completed}/{lessonProgress.total} exercícios
                          </span>
                          <span>{lessonProgress.percent}%</span>
                        </div>
                        <ProgressBar value={lessonProgress.percent} />
                      </div>
                    </button>
                  </Card>
                );
              })}
            </div>
          </section>
        );
      })}
    </div>
  );
}
