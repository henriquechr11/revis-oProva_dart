import 'dart:io';

abstract class Veiculo {
  String placa;

  Veiculo(this.placa);

  void realizarRevisao();
}

class Carro extends Veiculo {
  int portas;

  Carro(String placa, this.portas) : super(placa);

  @override
  void realizarRevisao() {
    print('Revisão do Carro');
    print('   Placa: $placa');
    print('   Portas: $portas');
  }
}

class Moto extends Veiculo {
  int cilindradas;

  Moto(String placa, this.cilindradas) : super(placa);

  @override
  void realizarRevisao() {
    print(' Revisão da Moto');
    print('   Placa: $placa');
    print('   Cilindradas: ${cilindradas}cc');
  }
}

void main() {
  List<Veiculo> oficina = [];

  int count = 0;
  while (count < 3) {
    print('\n--- Cadastro de Veículo ${count + 1}/3 ---');
    stdout.write('Tipo do veículo 1-Carro 2-Moto ');
    int tipo = int.parse(stdin.readLineSync()!);

    stdout.write('Digite a placa ');
    String placa = stdin.readLineSync()!.toUpperCase();

    if (tipo == 1) {
      stdout.write('Número de portas: ');
      int portas = int.parse(stdin.readLineSync()!);
      oficina.add(Carro(placa, portas));
      print('Carro cadastrado com sucesso');
    } else if (tipo == 2) {
      stdout.write('Cilindradas (cc): ');
      int cilindradas = int.parse(stdin.readLineSync()!);
      oficina.add(Moto(placa, cilindradas));
      print(' Moto cadastrada com sucesso');
    } else {
      print('Tipo inválido! Tente novamente');
      continue; 
    }

    count++;
  }

  print('\n--- Busca por Placa ---');
  stdout.write('Digite a placa para busca: ');
  String placaBusca = stdin.readLineSync()!.toUpperCase();

  bool encontrado = false;
  for (Veiculo v in oficina) {
    if (v.placa == placaBusca) {
      print('\nVeículo encontrado\n');
      v.realizarRevisao();
      encontrado = true;
      break;
    }
  }

  if (!encontrado) {
    print(' Placa "$placaBusca" não encontrada');
  }
}