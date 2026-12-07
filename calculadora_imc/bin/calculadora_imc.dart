import 'dart:convert';
import 'dart:io';

import 'package:calculadora_imc/calculadora_imc.dart';

void main() {
  print('================================');
  print('       CALCULADORA DE IMC');
  print('================================');

  try {
    stdout.write('Digite seu peso em kg: ');
    double peso = double.parse(stdin.readLineSync(encoding: utf8)!);

    stdout.write('Digite sua altura em metros: ');
    double altura = double.parse(stdin.readLineSync(encoding: utf8)!);

    final imcService = ImcService();

    final resultado = imcService.calcularImc(peso: peso, altura: altura);

    print('\n========== RESULTADO ==========');
    print('Peso: ${resultado.peso} kg');
    print('Altura: ${resultado.altura} m');
    print('IMC: ${resultado.resultado.toStringAsFixed(2)}');
    print('Classificação: ${resultado.classificacao}');
    print('================================');
  } on FormatException {
    print('Erro: digite apenas valores numéricos.');
  } on ArgumentError catch (erro) {
    print('Erro: ${erro.message}');
  }
}
