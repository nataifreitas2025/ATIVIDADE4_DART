import '../models/imc_model.dart';

class ImcService {
  ImcModel calcularImc({required double peso, required double altura}) {
    double resultado = peso / (altura * altura);

    String classificacao;

    if (resultado < 18.5) {
      classificacao = 'Abaixo do peso';
    } else if (resultado < 25) {
      classificacao = 'Peso normal';
    } else if (resultado < 30) {
      classificacao = 'Sobrepeso';
    } else {
      classificacao = 'Obesidade';
    }

    return ImcModel(
      peso: peso,
      altura: altura,
      resultado: resultado,
      classificacao: classificacao,
    );
  }
}
