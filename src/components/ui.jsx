import { cn } from '../lib/utils.js';

export function Button({
  variant = 'primary',
  size = 'md',
  className = '',
  children,
  ...props
}) {
  const variants = {
    primary:
      'bg-blue-600 text-white hover:bg-blue-700 active:bg-blue-800 shadow-sm',
    success:
      'bg-emerald-600 text-white hover:bg-emerald-700 active:bg-emerald-800 shadow-sm',
    danger:
      'bg-rose-600 text-white hover:bg-rose-700 active:bg-rose-800 shadow-sm',
    outline:
      'border border-slate-300 bg-white text-slate-800 hover:bg-slate-50 active:bg-slate-100',
    ghost:
      'text-slate-600 hover:bg-slate-100 active:bg-slate-200'
  };

  const sizes = {
    sm: 'px-3 py-2 text-sm rounded-lg gap-2',
    md: 'px-4 py-3 text-sm rounded-xl gap-2',
    lg: 'px-5 py-4 text-base rounded-2xl gap-3'
  };

  return (
    <button
      className={cn(
        'inline-flex items-center justify-center font-semibold transition disabled:opacity-50 disabled:cursor-not-allowed',
        variants[variant],
        sizes[size],
        className
      )}
      {...props}
    >
      {children}
    </button>
  );
}

export function Card({ className = '', children }) {
  return (
    <div className={cn('rounded-3xl border border-slate-200 bg-white shadow-sm', className)}>
      {children}
    </div>
  );
}

export function Badge({ className = '', children }) {
  return (
    <span
      className={cn(
        'inline-flex items-center rounded-full bg-blue-50 px-3 py-1 text-xs font-bold text-blue-700',
        className
      )}
    >
      {children}
    </span>
  );
}

export function ProgressBar({ value = 0, className = '' }) {
  const safeValue = Math.max(0, Math.min(100, Number(value) || 0));

  return (
    <div className={cn('h-3 w-full overflow-hidden rounded-full bg-slate-200', className)}>
      <div
        className="h-full rounded-full bg-emerald-500 transition-all"
        style={{ width: `${safeValue}%` }}
      />
    </div>
  );
}

export function Alert({ variant = 'info', className = '', children }) {
  const variants = {
    info: 'border-blue-200 bg-blue-50 text-blue-900',
    success: 'border-emerald-200 bg-emerald-50 text-emerald-900',
    error: 'border-rose-200 bg-rose-50 text-rose-900',
    warning: 'border-amber-200 bg-amber-50 text-amber-900'
  };

  return (
    <div className={cn('rounded-2xl border px-4 py-3 text-sm font-medium', variants[variant], className)}>
      {children}
    </div>
  );
}
