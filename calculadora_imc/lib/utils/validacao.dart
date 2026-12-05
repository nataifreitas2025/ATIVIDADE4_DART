class Validacao {
  static void validarPeso(double peso) {
    if (peso <= 0) {
      throw ArgumentError('O peso deve ser maior que zero.');
    }
  }

  static void validarAltura(double altura) {
    if (altura <= 0) {
      throw ArgumentError('A altura deve ser maior que zero.');
    }
  }
}
