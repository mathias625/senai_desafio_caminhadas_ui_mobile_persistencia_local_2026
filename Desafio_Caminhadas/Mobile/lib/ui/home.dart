import 'package:flutter/material.dart';

import '../models/caminhada.dart';
import '../root/file.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Caminhada> caminhadas = [];

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  Future<void> carregarDados() async {
    String dados = await GerenciarCaminhadas.abrir();

    if (dados.isEmpty) {
      return;
    }

    List<String> linhas = dados.split('\n');

    setState(() {
      caminhadas = linhas
          .where((linha) => linha.trim().isNotEmpty)
          .map((linha) => Caminhada.fromCSV(linha))
          .toList();
    });
  }

  Future<void> salvarDados() async {
    String conteudo = caminhadas.map((c) => c.toCSV()).join('\n');

    await GerenciarCaminhadas.salvar(conteudo);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Caminhadas"),
        actions: [
          IconButton(
            onPressed: cadastrar,
            icon: Icon(Icons.add, size: 32),
          ),
        ],
      ),
      body: caminhadas.isEmpty
          ? Center(
              child: Text(
                "Nenhuma caminhada cadastrada",
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'PatrickHand',
                ),
              ),
            )
          : ListView.separated(
              itemCount: caminhadas.length,
              separatorBuilder: (_, _) => Divider(),
              itemBuilder: (context, i) {
                final caminhada = caminhadas[i];

                return ListTile(
                  onTap: () => editar(i),
                  title: Text(
                    "${caminhada.partida} → ${caminhada.chegada}",
                  ),
                  subtitle: Text(
                    "${caminhada.distanciaEmKm.toStringAsFixed(2)} km • "
                    "${caminhada.pesoAtualKg.toStringAsFixed(1)} kg • "
                    "${caminhada.calorias.toStringAsFixed(1)} kcal",
                  ),
                  trailing: IconButton(
                    onPressed: () => excluir(i),
                    icon: Icon(Icons.delete),
                  ),
                );
              },
            ),
    );
  }

  void cadastrar() {
    final partidaController = TextEditingController();
    final chegadaController = TextEditingController();
    final distanciaController = TextEditingController();
    final pesoController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Nova caminhada"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: partidaController,
                  decoration: InputDecoration(
                    labelText: "Partida",
                  ),
                ),
                TextField(
                  controller: chegadaController,
                  decoration: InputDecoration(
                    labelText: "Chegada",
                  ),
                ),
                TextField(
                  controller: distanciaController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Distância em km",
                  ),
                ),
                TextField(
                  controller: pesoController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Peso atual em kg",
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancelar"),
            ),
            TextButton(
              onPressed: () {
                String partida = partidaController.text.trim();
                String chegada = chegadaController.text.trim();

                double? distancia = double.tryParse(
                  distanciaController.text.replaceAll(',', '.'),
                );

                double? peso = double.tryParse(
                  pesoController.text.replaceAll(',', '.'),
                );

                if (partida.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Digite o local de partida"),
                    ),
                  );
                  return;
                }

                if (chegada.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Digite o local de chegada"),
                    ),
                  );
                  return;
                }

                if (distancia == null || distancia <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Digite uma distância válida"),
                    ),
                  );
                  return;
                }

                if (peso == null || peso <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Digite um peso válido"),
                    ),
                  );
                  return;
                }

                setState(() {
                  caminhadas.add(
                    Caminhada(
                      partida: partida,
                      chegada: chegada,
                      distanciaEmKm: distancia,
                      pesoAtualKg: peso,
                    ),
                  );
                });

                salvarDados();

                Navigator.pop(context);
              },
              child: Text("Cadastrar"),
            ),
          ],
        );
      },
    );
  }

  void editar(int indice) {
    final caminhada = caminhadas[indice];

    final partidaController =
        TextEditingController(text: caminhada.partida);

    final chegadaController =
        TextEditingController(text: caminhada.chegada);

    final distanciaController = TextEditingController(
      text: caminhada.distanciaEmKm.toString(),
    );

    final pesoController = TextEditingController(
      text: caminhada.pesoAtualKg.toString(),
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Editar caminhada"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: partidaController,
                  decoration: InputDecoration(
                    labelText: "Partida",
                  ),
                ),
                TextField(
                  controller: chegadaController,
                  decoration: InputDecoration(
                    labelText: "Chegada",
                  ),
                ),
                TextField(
                  controller: distanciaController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Distância em km",
                  ),
                ),
                TextField(
                  controller: pesoController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Peso atual em kg",
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancelar"),
            ),
            TextButton(
              onPressed: () {
                String partida = partidaController.text.trim();
                String chegada = chegadaController.text.trim();

                double? distancia = double.tryParse(
                  distanciaController.text.replaceAll(',', '.'),
                );

                double? peso = double.tryParse(
                  pesoController.text.replaceAll(',', '.'),
                );

                if (partida.isEmpty ||
                    chegada.isEmpty ||
                    distancia == null ||
                    distancia <= 0 ||
                    peso == null ||
                    peso <= 0) {
                  return;
                }

                setState(() {
                  caminhadas[indice] = Caminhada(
                    partida: partida,
                    chegada: chegada,
                    distanciaEmKm: distancia,
                    pesoAtualKg: peso,
                  );
                });

                salvarDados();

                Navigator.pop(context);
              },
              child: Text("Salvar"),
            ),
          ],
        );
      },
    );
  }

  void excluir(int indice) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Excluir caminhada"),
          content: Text(
            "Confirma a exclusão desta caminhada?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancelar"),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  caminhadas.removeAt(indice);
                });

                salvarDados();

                Navigator.pop(context);
              },
              child: Text("Excluir"),
            ),
          ],
        );
      },
    );
  }
}