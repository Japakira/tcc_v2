import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tcc_v2/services/tarefa_service.dart';

class NovaTarefa extends StatefulWidget {
  final String iniciativaId;

  const NovaTarefa({super.key, required this.iniciativaId});

  @override
  State<NovaTarefa> createState() => _NovaTarefaState();
}

class _NovaTarefaState extends State<NovaTarefa> {
  final _nomeController = TextEditingController();
  final _descricaoController = TextEditingController();

  final TarefaService _tarefaService = TarefaService();

  Future<void> _criarTarefa() async {
    final nome = _nomeController.text.trim();
    final descricao = _descricaoController.text.trim();

    if (nome.isEmpty || descricao.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Preencha nome e descrição")),
      );
      return;
    }

    final tarefaData = {
      'tarefaNome': nome,
      'tarefaDescricao': descricao,
      'finalizado': false,
      'prazo': Timestamp.now(),
      'iniciativaMae': widget.iniciativaId, // ✅ AGORA CORRETO
      'responsaveis': <String>[],
    };

    print("📤 Enviando tarefa para Firestore:");
    print(tarefaData);

    final tarefaId = await _tarefaService.addTarefa(tarefaData: tarefaData);

    if (tarefaId != null) {
      print("✅ Tarefa criada com sucesso: $tarefaId");
      Navigator.pop(context, true); // opcional: sinalizar sucesso
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Erro ao criar tarefa")));
    }
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF253334),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text(
              "Nova Tarefa",
              style: TextStyle(fontSize: 30, color: Colors.white),
            ),
            const SizedBox(height: 30),

            SizedBox(
              height: 70,
              child: TextFormField(
                controller: _nomeController,
                expands: true,
                maxLines: null,
                decoration: const InputDecoration(
                  hintText: "Nome da nova Tarefa",
                  hintStyle: TextStyle(color: Colors.white70),
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 200,
              child: TextFormField(
                controller: _descricaoController,
                expands: true,
                maxLines: null,
                decoration: const InputDecoration(
                  hintText: "Descrição da Tarefa",
                  hintStyle: TextStyle(color: Colors.white70),
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 50),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: _botao("Cancelar"),
                ),
                GestureDetector(onTap: _criarTarefa, child: _botao("Criar")),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _botao(String texto) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color(0xFF7C9A92),
      ),
      child: Center(
        child: Text(
          texto,
          style: const TextStyle(
            color: Colors.white,
            fontFamily: "Alegreya",
            fontSize: 25,
          ),
        ),
      ),
    );
  }
}
