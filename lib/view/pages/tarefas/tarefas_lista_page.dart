import 'package:flutter/material.dart';
import 'package:tcc_v2/models/tarefa_model.dart';
import 'package:tcc_v2/services/tarefa_service.dart';
import 'package:tcc_v2/view/pages/iniciativas/iniciativa_detalhes_page.dart';
import 'package:tcc_v2/view/pages/tarefas/tarefa_nova_page.dart';
import 'package:tcc_v2/view/widgets/cartao_tarefa.dart';

class PaginaListaTarefas extends StatefulWidget {
  final String iniciativaId;
  final String iniciativaNome;
  final String iniciativaDescricao;
  final List<String> gestores;
  final bool finalizado;

  const PaginaListaTarefas({
    super.key,
    required this.iniciativaId,
    required this.iniciativaNome,
    required this.iniciativaDescricao,
    required this.gestores,
    required this.finalizado,
  });

  @override
  State<PaginaListaTarefas> createState() => _PaginaListaTarefasState();
}

class _PaginaListaTarefasState extends State<PaginaListaTarefas> {
  List<Tarefa> _tarefas = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregarTarefas();
  }

  Future<void> _carregarTarefas() async {
    final result = await TarefaService().getTarefasById(widget.iniciativaId);

    setState(() {
      _tarefas = result;
      _carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.white),
        backgroundColor: const Color(0xFF253334),
        title: Text(
          widget.iniciativaNome,
          style: const TextStyle(fontSize: 28, color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => PaginaDetalheIniciativa(
                    nome: widget.iniciativaNome,
                    descricao: widget.iniciativaDescricao,
                    tamanho: _tarefas.length,
                    gestores: widget.gestores,
                  ),
                ),
              );
            },
          ),
        ],
      ),

      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : _tarefas.isEmpty
          ? const Center(
              child: Text(
                "Nenhuma tarefa cadastrada",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 100),
              itemCount: _tarefas.length,
              itemBuilder: (context, index) {
                final tarefa = _tarefas[index];

                return CartaoTarefa(
                  tarefaId: tarefa.id,
                  nome: tarefa.tarefaNome,
                  descricao: tarefa.tarefaDescricao,
                  prazo: tarefa.prazo,
                  responsaveis: tarefa.responsaveis,
                  gestores: widget.gestores,
                );
              },
            ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF7C9A92),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NovaTarefa()),
          );
        },
        label: const Text(
          "Nova Tarefa",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
