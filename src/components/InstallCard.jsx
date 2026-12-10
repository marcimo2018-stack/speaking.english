import { useEffect, useState } from 'react';
import { Download, Smartphone, Share, PlusSquare, X, CheckCircle2 } from 'lucide-react';
import { Button, Card } from './ui.jsx';
import { aoMudar, podeInstalar, jaInstalado, ehIOS, instalar } from '../lib/install.js';

export default function InstallCard() {
  const [, forcar] = useState(0);
  const [instalado, setInstalado] = useState(() => jaInstalado());
  const [ios, setIos] = useState(() => ehIOS());
  const [ajuda, setAjuda] = useState(false);
  const [aviso, setAviso] = useState('');

  useEffect(() => aoMudar(() => forcar((n) => n + 1)), []);

  if (instalado) {
    return (
      <Card className="mt-4 flex items-center gap-3 p-4">
        <CheckCircle2 size={20} className="text-emerald-600" />
        <p className="text-sm font-bold text-slate-700">Aplicativo instalado neste aparelho.</p>
      </Card>
    );
  }

  async function clicar() {
    setAviso('');
    if (podeInstalar()) {
      const r = await instalar();
      if (r.ok) setInstalado(true);
      else setAjuda(true);
      return;
    }
    setAjuda(true);
  }

  return (
    <>
      <Card className="mt-4 p-4">
        <div className="flex items-center gap-3">
          <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl bg-emerald-50 text-emerald-600">
            <Smartphone size={20} />
          </span>
          <div className="min-w-0 flex-1">
            <p className="text-base font-extrabold text-slate-900">Instalar aplicativo</p>
            <p className="text-xs text-slate-500">Cria um ícone na tela do celular. Abre o site como app, sem barra de navegador.</p>
          </div>
          <Button size="sm" onClick={clicar}>
            <Download size={16} />
            Instalar
          </Button>
        </div>
        {aviso && <p className="mt-2 text-xs text-slate-500">{aviso}</p>}
      </Card>

      {ajuda && (
        <div className="fixed inset-0 z-[60] flex items-end justify-center bg-slate-950/60 p-4 sm:items-center">
          <Card className="w-full max-w-md p-5">
            <div className="flex items-center justify-between">
              <h3 className="text-lg font-extrabold text-slate-900">Como instalar</h3>
              <Button variant="ghost" size="sm" onClick={() => setAjuda(false)}><X size={16} /></Button>
            </div>

            {ios ? (
              <ol className="mt-4 space-y-3 text-sm text-slate-700">
                <li className="flex gap-2"><Share size={18} className="shrink-0 text-blue-600" /> Toque no botão <strong>Compartilhar</strong> do Safari (quadrado com seta para cima).</li>
                <li className="flex gap-2"><PlusSquare size={18} className="shrink-0 text-blue-600" /> Escolha <strong>Adicionar à Tela de Início</strong>.</li>
                <li className="flex gap-2"><CheckCircle2 size={18} className="shrink-0 text-emerald-600" /> Confirme em <strong>Adicionar</strong>. O ícone aparece na tela.</li>
              </ol>
            ) : (
              <ol className="mt-4 space-y-3 text-sm text-slate-700">
                <li>1. Abra o menu do navegador (três pontos no Android, ou o ícone de instalar na barra de endereço no computador).</li>
                <li>2. Escolha <strong>Instalar app</strong> ou <strong>Adicionar à tela inicial</strong>.</li>
                <li>3. Confirme. O ícone do Speaking English aparece na tela.</li>
              </ol>
            )}

            <p className="mt-4 text-xs text-slate-500">
              É apenas um atalho: o conteúdo continua vindo do site e se atualiza sozinho.
            </p>

            <Button className="mt-4 w-full" onClick={() => setAjuda(false)}>Entendi</Button>
          </Card>
        </div>
      )}
    </>
  );
}