import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tcc_v2/view/pages/tarefas/tarefa_detalhes_page.dart';

class CartaoTarefa extends StatelessWidget {
  final String tarefaId;
  final String nome;
  final String descricao;
  final DateTime prazo;
  final List<String> responsaveis;
  final List<String> gestores;

  const CartaoTarefa({
    super.key,
    required this.tarefaId,
    required this.nome,
    required this.descricao,
    required this.prazo,
    required this.responsaveis,
    required this.gestores,
  });

  String _formatarPrazo(DateTime data) {
    return "${data.day.toString().padLeft(2, '0')}/"
        "${data.month.toString().padLeft(2, '0')}/"
        "${data.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: ListTile(
        title: Text(nome, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(descricao, maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 14),
                const SizedBox(width: 6),
                Text(
                  "Prazo: ${_formatarPrazo(prazo)}",
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Get.to(
            () => PaginaDetalheTarefa(
              tarefaId: tarefaId,
              descricao: descricao,
              responsaveis: responsaveis,
              gestores: gestores,
            ),
          );
        },
      ),
    );
  }
}
