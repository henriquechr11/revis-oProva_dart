import 'dart:io';

abstract class Dispositivo {
  String nome;

  Dispositivo(this.nome);

  void ligar();
}

class Lampada extends Dispositivo {
  int intensidade;

  Lampada(String nome, this.intensidade) : super(nome);

  @override
  void ligar() {
    print('💡 $nome ligada com intensidade $intensidade%.');
  }
}

class ArCondicionado extends Dispositivo {
  int temperatura;

  ArCondicionado(String nome, this.temperatura) : super(nome);

  @override
  void ligar() {
    print(' $nome ligado a $temperatura°C.');
  }
}

void main() {
  stdout.write('Qual dispositivo deseja configurar 1-Lâmpada  2-Ar Condicionado ');
  int opcao = int.parse(stdin.readLineSync()!);

  if (opcao == 1) {
    stdout.write('Informe a intensidade da lâmpada 0 a 100 ');
    int intensidade = int.parse(stdin.readLineSync()!);

    if (intensidade < 0 || intensidade > 100) {
      print('Valor Invalido A intensidade deve estar entre 0 e 100.');
    } else {
      Lampada lampada = Lampada('Lâmpada', intensidade);
      lampada.ligar();
    }
  } else if (opcao == 2) {
    stdout.write('Informe a temperatura do ar condicionado ');
    int temperatura = int.parse(stdin.readLineSync()!);

    if (temperatura < 16 || temperatura > 30) {
      print('Temperatura fora do limite Use entre 16°C e 30°C.');
    } else {
      ArCondicionado ar = ArCondicionado('Ar Condicionado', temperatura);
      ar.ligar();
    }
  } else {
    print('Opção invalida');
  }
}