import 'dart:io';

abstract class Encomenda {
  String codigo;
  double peso;

  Encomenda(this.codigo, this.peso);

  int get prazo;

  void gerarEtiqueta() {
    print('Encomenda $codigo confirmada! Prazo de entrega: $prazo dias.');
  }
}

class EnvioNormal extends Encomenda {
  EnvioNormal(String codigo, double peso) : super(codigo, peso);

  @override
  int get prazo => 10;
}

class EnvioSedex extends Encomenda {
  EnvioSedex(String codigo, double peso) : super(codigo, peso);

  @override
  int get prazo => 2;
}

void main() {
  stdout.write('Digite o codigo da encomenda: ');
  String codigo = stdin.readLineSync()!;

  stdout.write('Digite o peso da encomenda kg ');
  double peso = double.parse(stdin.readLineSync()!);

  if (peso > 30) {
    print('Erro');
    return;
  }

  stdout.write('Qual o tipo de frete? 1-Normal 2-Sedex ');
  int tipo = int.parse(stdin.readLineSync()!);

  Encomenda encomenda;

  if (tipo == 1) {
    encomenda = EnvioNormal(codigo, peso);
  } else if (tipo == 2) {
    encomenda = EnvioSedex(codigo, peso);
  } else {
    print('frete invalido');
    return;
  }

  encomenda.gerarEtiqueta();
}