class Caminhada {
  String partida;
  String chegada;
  double distanciaEmKm;
  double pesoAtualKg;

  Caminhada({
    required this.partida,
    required this.chegada,
    required this.distanciaEmKm,
    required this.pesoAtualKg,
  });

  double get calorias {
    return 0.7 * pesoAtualKg * distanciaEmKm;
  }

  String toCSV() {
    return '$partida,$chegada,$distanciaEmKm,$pesoAtualKg';
  }

  factory Caminhada.fromCSV(String csv) {
    List<String> partes = csv.split(',');

    return Caminhada(
      partida: partes[0],
      chegada: partes[1],
      distanciaEmKm: double.parse(partes[2]),
      pesoAtualKg: double.parse(partes[3]),
    );
  }
}