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
      'bg-gradient-to-r from-blue-600 to-indigo-600 text-white hover:from-blue-700 hover:to-indigo-700 shadow-sm',
    success:
      'bg-gradient-to-r from-emerald-600 to-teal-600 text-white hover:from-emerald-700 hover:to-teal-700 shadow-sm',
    danger:
      'bg-gradient-to-r from-rose-600 to-red-600 text-white hover:from-rose-700 hover:to-red-700 shadow-sm',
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
        'inline-flex items-center justify-center font-semibold transition app-card-hover disabled:opacity-50 disabled:cursor-not-allowed',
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
    <div
      className={cn(
        'rounded-3xl border border-slate-200 bg-white shadow-sm',
        className
      )}
    >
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
        className="h-full rounded-full bg-gradient-to-r from-emerald-400 to-teal-500 transition-all duration-700"
        style={{ width: `${safeValue}%` }}
      />
    </div>
  );
}

export function ProgressRing({
  value = 0,
  size = 64,
  stroke = 8,
  className = '',
  children
}) {
  const safeValue = Math.max(0, Math.min(100, Number(value) || 0));
  const radius = (size - stroke) / 2;
  const circumference = 2 * Math.PI * radius;
  const offset = circumference - (safeValue / 100) * circumference;

  return (
    <div
      className={cn('relative inline-flex items-center justify-center', className)}
      style={{ width: size, height: size }}
    >
      <svg width={size} height={size} className="-rotate-90">
        <circle
          cx={size / 2}
          cy={size / 2}
          r={radius}
          stroke="rgba(255,255,255,0.25)"
          strokeWidth={stroke}
          fill="none"
        />
        <circle
          cx={size / 2}
          cy={size / 2}
          r={radius}
          stroke="currentColor"
          strokeWidth={stroke}
          fill="none"
          strokeLinecap="round"
          strokeDasharray={circumference}
          strokeDashoffset={offset}
          className="transition-all duration-700"
        />
      </svg>
      <div className="absolute inset-0 flex items-center justify-center">
        {children}
      </div>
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
    <div
      className={cn(
        'rounded-2xl border px-4 py-3 text-sm font-medium',
        variants[variant],
        className
      )}
    >
      {children}
    </div>
  );
}
