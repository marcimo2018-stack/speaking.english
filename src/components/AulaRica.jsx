import {
  Target, Compass, Ruler, Table2, Languages, AlertTriangle,
  Briefcase, GitCompare, Volume2, ListChecks, Footprints, BookMarked, ClipboardCheck
} from 'lucide-react';
import { Card, Badge } from './ui.jsx';

function Secao({ icone: Icone, titulo, cor, children, contagem }) {
  return (
    <Card className="mt-4 p-5">
      <div className="flex items-center justify-between gap-2">
        <div className="flex items-center gap-2">
          <Icone size={20} className={cor} />
          <h3 className="aula-sub">{titulo}</h3>
        </div>
        {typeof contagem === 'number' && contagem > 0 && (
          <Badge className="bg-slate-100 text-slate-600">{contagem}</Badge>
        )}
      </div>
      <div className="mt-3">{children}</div>
    </Card>
  );
}

export default function AulaRica({ conteudo, onConcluir }) {
  if (!conteudo) return null;
  const c = conteudo;

  return (
    <div>
      {c.objetivo && (
        <Secao icone={Target} titulo="Para que serve isso" cor="text-emerald-600">
          <p className="aula">{c.objetivo}</p>
        </Secao>
      )}

      {c.situacao && (
        <Secao icone={Compass} titulo="Situação real" cor="text-blue-600">
          <p className="aula">{c.situacao}</p>
        </Secao>
      )}

      {c.regra && (
        <Secao icone={Ruler} titulo="A regra, explicada" cor="text-violet-600">
          <p className="aula">{c.regra}</p>
          {c.formula && <div className="aula-formula mt-4">{c.formula}</div>}
        </Secao>
      )}

      {c.passos?.length > 0 && (
        <Secao icone={Footprints} titulo="Passo a passo" cor="text-blue-600" contagem={c.passos.length}>
          <div className="space-y-4">
            {c.passos.map((p, i) => (
              <div key={i} className="flex gap-3">
                <span className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-blue-100 text-sm font-extrabold text-blue-700">{i + 1}</span>
                <div>
                  <p className="aula-sub">{p.titulo}</p>
                  <p className="aula mt-1">{p.texto}</p>
                </div>
              </div>
            ))}
          </div>
        </Secao>
      )}

      {c.tabela?.linhas?.length > 0 && (
        <Secao icone={Table2} titulo="Todas as formas" cor="text-blue-600" contagem={c.tabela.linhas.length}>
          <div className="overflow-x-auto">
            <table className="aula-tabela">
              <thead><tr>{(c.tabela.colunas ?? []).map((col, i) => <th key={i}>{col}</th>)}</tr></thead>
              <tbody>{c.tabela.linhas.map((linha, i) => <tr key={i}>{linha.map((cel, j) => <td key={j}>{cel}</td>)}</tr>)}</tbody>
            </table>
          </div>
        </Secao>
      )}

      {c.exemplos?.length > 0 && (
        <Secao icone={Languages} titulo="Exemplos com tradução" cor="text-emerald-600" contagem={c.exemplos.length}>
          <div className="space-y-2">
            {c.exemplos.map((ex, i) => (
              <div key={i} className="aula-exemplo">
                <p className="aula-exemplo-en">{ex.en}</p>
                <p className="aula-exemplo-pt">{ex.pt}</p>
              </div>
            ))}
          </div>
        </Secao>
      )}

      {c.vocabulario?.length > 0 && (
        <Secao icone={BookMarked} titulo="Vocabulário deste tema" cor="text-violet-600" contagem={c.vocabulario.length}>
          <div className="overflow-x-auto">
            <table className="aula-tabela">
              <thead><tr><th>Inglês</th><th>Português</th><th>Exemplo</th></tr></thead>
              <tbody>
                {c.vocabulario.map((v, i) => (
                  <tr key={i}>
                    <td className="font-bold">{v.en}</td>
                    <td>{v.pt}</td>
                    <td className="text-slate-500">{v.exemplo}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </Secao>
      )}

      {c.erros?.length > 0 && (
        <Secao icone={AlertTriangle} titulo="Erros que brasileiros cometem" cor="text-rose-600" contagem={c.erros.length}>
          <div className="space-y-3">
            {c.erros.map((e, i) => (
              <div key={i} className="aula-erro">
                <p className="text-sm font-bold text-rose-700 line-through">{e.errado}</p>
                <p className="aula-exemplo-en mt-1">{e.certo}</p>
                <p className="aula mt-1">{e.porque}</p>
              </div>
            ))}
          </div>
        </Secao>
      )}

      {c.diaadia?.length > 0 && (
        <Secao icone={Briefcase} titulo="Uso no dia a dia" cor="text-amber-600" contagem={c.diaadia.length}>
          <div className="space-y-3">
            {c.diaadia.map((d, i) => (
              <div key={i} className="aula-dica">
                <Badge className="bg-amber-100 text-amber-800">{d.contexto}</Badge>
                <p className="aula-exemplo-en mt-2">{d.en}</p>
                <p className="aula-exemplo-pt">{d.pt}</p>
              </div>
            ))}
          </div>
        </Secao>
      )}

      {c.contraste && (
        <Secao icone={GitCompare} titulo="Não confunda" cor="text-violet-600">
          <p className="aula">{c.contraste}</p>
        </Secao>
      )}

      {c.pronuncia && (
        <Secao icone={Volume2} titulo="Como soa" cor="text-blue-600">
          <p className="aula">{c.pronuncia}</p>
        </Secao>
      )}

      {c.dialogos?.length > 0 && (
        <Secao icone={Languages} titulo="Diálogo da situação" cor="text-blue-600" contagem={c.dialogos.length}>
          <div className="space-y-4">
            {c.dialogos.map((d, i) => (
              <div key={i} className="rounded-2xl border border-slate-200 p-4">
                <Badge className="bg-blue-50 text-blue-700">{d.contexto}</Badge>
                <div className="mt-3 space-y-2">
                  {(d.linhas ?? []).map((l, j) => (
                    <div key={j} className="flex gap-2">
                      <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-full bg-slate-100 text-xs font-extrabold text-slate-600">{l.quem}</span>
                      <div>
                        <p className="aula-exemplo-en">{l.en}</p>
                        <p className="aula-exemplo-pt">{l.pt}</p>
                      </div>
                    </div>
                  ))}
                </div>
              </div>
            ))}
          </div>
        </Secao>
      )}

      {c.contracoes?.length > 0 && (
        <Secao icone={GitCompare} titulo="Contrações: livro × fala" cor="text-violet-600" contagem={c.contracoes.length}>
          <div className="overflow-x-auto">
            <table className="aula-tabela">
              <thead><tr><th>Livro</th><th>Fala real</th><th>Português</th></tr></thead>
              <tbody>
                {c.contracoes.map((x, i) => (
                  <tr key={i}><td className="text-slate-500">{x.full}</td><td className="font-extrabold text-violet-700">{x.natural}</td><td>{x.pt}</td></tr>
                ))}
              </tbody>
            </table>
          </div>
        </Secao>
      )}

      {c.reducoes?.length > 0 && (
        <Secao icone={Volume2} titulo="Fala reduzida (nativos dizem assim)" cor="text-rose-600" contagem={c.reducoes.length}>
          <div className="overflow-x-auto">
            <table className="aula-tabela">
              <thead><tr><th>Forma completa</th><th>Redução</th><th>Português</th></tr></thead>
              <tbody>
                {c.reducoes.map((x, i) => (
                  <tr key={i}><td className="text-slate-500">{x.full}</td><td className="font-extrabold text-rose-700">{x.reduced}</td><td>{x.pt}</td></tr>
                ))}
              </tbody>
            </table>
          </div>
        </Secao>
      )}

      {c.frases?.length > 0 && (
        <Secao icone={Briefcase} titulo="Frases prontas para usar" cor="text-emerald-600" contagem={c.frases.length}>
          <div className="space-y-2">
            {c.frases.map((f, i) => (
              <div key={i} className="aula-exemplo">
                <p className="aula-exemplo-en">{f.en}</p>
                <p className="aula-exemplo-pt">{f.pt}</p>
              </div>
            ))}
          </div>
        </Secao>
      )}
      {c.resumo?.length > 0 && (
        <Secao icone={ListChecks} titulo="Guarde isto" cor="text-emerald-600" contagem={c.resumo.length}>
          <ol className="space-y-2">
            {c.resumo.map((r, i) => (
              <li key={i} className="flex gap-3">
                <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-full bg-emerald-100 text-sm font-extrabold text-emerald-700">{i + 1}</span>
                <span className="aula">{r}</span>
              </li>
            ))}
          </ol>
        </Secao>
      )}

      {c.checklist?.length > 0 && (
        <Secao icone={ClipboardCheck} titulo="Você consegue responder?" cor="text-blue-600" contagem={c.checklist.length}>
          <ul className="space-y-2">
            {c.checklist.map((q, i) => (
              <li key={i} className="aula flex gap-2">
                <span className="text-blue-600">▢</span>
                <span>{q}</span>
              </li>
            ))}
          </ul>
        </Secao>
      )}

      {onConcluir && (
        <button
          onClick={onConcluir}
          className="app-card-hover mt-6 w-full rounded-2xl bg-gradient-to-r from-emerald-600 to-teal-600 px-5 py-4 text-base font-extrabold text-white shadow"
        >
          Li a aula. Quero praticar.
        </button>
      )}
    </div>
  );
}