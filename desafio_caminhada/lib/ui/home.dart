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
    String conteudo =
        caminhadas.map((c) => c.toCSV()).join('\n');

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
                double? distancia =
                    double.tryParse(
                      distanciaController.text.replaceAll(',', '.'),
                    );

                double? peso =
                    double.tryParse(
                      pesoController.text.replaceAll(',', '.'),
                    );

                if (partidaController.text.isEmpty ||
                    chegadaController.text.isEmpty ||
                    distancia == null ||
                    peso == null) {
                  return;
                }

                setState(() {
                  caminhadas.add(
                    Caminhada(
                      partida: partidaController.text,
                      chegada: chegadaController.text,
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

    final distanciaController =
        TextEditingController(
          text: caminhada.distanciaEmKm.toString(),
        );

    final pesoController =
        TextEditingController(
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
                double? distancia =
                    double.tryParse(
                      distanciaController.text.replaceAll(',', '.'),
                    );

                double? peso =
                    double.tryParse(
                      pesoController.text.replaceAll(',', '.'),
                    );

                if (partidaController.text.isEmpty ||
                    chegadaController.text.isEmpty ||
                    distancia == null ||
                    peso == null) {
                  return;
                }

                setState(() {
                  caminhadas[indice] = Caminhada(
                    partida: partidaController.text,
                    chegada: chegadaController.text,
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