import 'dart:io';

abstract class Pagamento {
  double valorOriginal;

  Pagamento(this.valorOriginal);

  double processar();
}

class Cartao extends Pagamento {
  Cartao(double valor) : super(valor);

  @override
  double processar() {
    return valorOriginal * 1.02;
  }
}

class Pix extends Pagamento {
  Pix(double valor) : super(valor);

 

  @override
  double processar() {
    return valorOriginal * 0.90;
  }
}

void main() {
  stdout.write('Informe o saldo da sua conta: R\$ ');
  double saldoConta = double.parse(stdin.readLineSync()!);

  stdout.write('Qual a forma de pagamento? (1-Cartão / 2-Pix): ');
  int opcao = int.parse(stdin.readLineSync()!);

  stdout.write('Informe o valor da compra: R\$ ');
  double valorCompra = double.parse(stdin.readLineSync()!);

  Pagamento pagamento;
  if (opcao == 1) {
    pagamento = Cartao(valorCompra);
  } else {
    pagamento = Pix(valorCompra);
  }

  double valorF = pagamento.processar();

  if (valorF <= saldoConta) {
    double saldoRestante = saldoConta - valorF;
    print('Pagamento de R\$ ${valorF.toStringAsFixed(2)} Aprovado! '
        'Saldo restante: R\$ ${saldoRestante.toStringAsFixed(2)}');
  } else {
    double valorFaltou = valorF - saldoConta;
    print('Pagamento Negado! Saldo insuficiente. '
        'Faltam R\$ ${valorFaltou.toStringAsFixed(2)}');
  }
}