import {
  Target, Compass, Ruler, Table2, Languages,
  AlertTriangle, Briefcase, GitCompare, Volume2, ListChecks
} from 'lucide-react';
import { Card, Badge } from './ui.jsx';

function Secao({ icone: Icone, titulo, cor, children }) {
  return (
    <Card className="mt-4 p-5">
      <div className="flex items-center gap-2">
        <Icone size={20} className={cor} />
        <h3 className="aula-sub">{titulo}</h3>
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

      {c.tabela?.linhas?.length > 0 && (
        <Secao icone={Table2} titulo="Todas as formas" cor="text-blue-600">
          <div className="overflow-x-auto">
            <table className="aula-tabela">
              <thead>
                <tr>{(c.tabela.colunas ?? []).map((col, i) => <th key={i}>{col}</th>)}</tr>
              </thead>
              <tbody>
                {c.tabela.linhas.map((linha, i) => (
                  <tr key={i}>{linha.map((cel, j) => <td key={j}>{cel}</td>)}</tr>
                ))}
              </tbody>
            </table>
          </div>
        </Secao>
      )}

      {c.exemplos?.length > 0 && (
        <Secao icone={Languages} titulo={'Exemplos com tradução (' + c.exemplos.length + ')'} cor="text-emerald-600">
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

      {c.erros?.length > 0 && (
        <Secao icone={AlertTriangle} titulo="Erros que brasileiros cometem" cor="text-rose-600">
          <div className="space-y-3">
            {c.erros.map((e, i) => (
              <div key={i} className="aula-erro">
                <p className="text-sm font-bold text-rose-700 line-through">{e.errado}</p>
                <p className="aula-exemplo-en mt-1">{e.certo}</p>
                <p className="mt-1 text-sm text-slate-600">{e.porque}</p>
              </div>
            ))}
          </div>
        </Secao>
      )}

      {c.diaadia?.length > 0 && (
        <Secao icone={Briefcase} titulo="Uso no dia a dia" cor="text-amber-600">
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

      {c.resumo?.length > 0 && (
        <Secao icone={ListChecks} titulo="Guarde isto" cor="text-emerald-600">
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