import { Component } from 'react';
import { Button, Card, Alert } from './ui.jsx';

export default class ErrorBoundary extends Component {
  constructor(props) {
    super(props);
    this.state = { erro: null };
  }

  static getDerivedStateFromError(erro) {
    return { erro };
  }

  componentDidCatch(erro, info) {
    console.error('Erro de tela:', erro, info);
  }

  render() {
    if (this.state.erro) {
      return (
        <div className="mx-auto max-w-2xl">
          <Alert variant="error" className="mt-4">
            Algo falhou ao montar esta tela. Seus dados estão seguros.
          </Alert>
          <Card className="mt-4 p-5">
            <p className="text-sm text-slate-600">
              Detalhe técnico: {String(this.state.erro?.message ?? this.state.erro)}
            </p>
            <div className="mt-4 flex flex-col gap-2 sm:flex-row">
              <Button onClick={() => this.setState({ erro: null })}>Tentar de novo</Button>
              <Button variant="outline" onClick={() => this.props.onHome?.()}>Ir para o início</Button>
            </div>
          </Card>
        </div>
      );
    }
    return this.props.children;
  }
}