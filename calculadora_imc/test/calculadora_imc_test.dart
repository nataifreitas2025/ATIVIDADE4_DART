import 'package:calculadora_imc/calculadora_imc.dart';
import 'package:test/test.dart';

void main() {
  group('Testes da Calculadora de IMC', () {
    test('Deve calcular o IMC corretamente', () {
      final service = ImcService();

      final resultado = service.calcularImc(peso: 70, altura: 1.75);

      expect(resultado.resultado, closeTo(22.86, 0.01));
      expect(resultado.classificacao, 'Peso normal');
    });

    test('Deve identificar peso inválido', () {
      final service = ImcService();

      expect(
        () => service.calcularImc(peso: 0, altura: 1.75),
        throwsArgumentError,
      );
    });
  });
}
