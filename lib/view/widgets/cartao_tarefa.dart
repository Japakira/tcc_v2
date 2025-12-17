import 'package:flutter/material.dart';
import 'package:tcc_v2/services/tarefa_service.dart';

class CartaoTarefa extends StatefulWidget {
  // === Dados da tarefa ===
  final String tarefaId;
  final String nome;
  final String descricao;
  final bool finalizado;

  // === Parâmetros transitórios ===
  final String iniciativaId;
  final List<String> responsaveis;
  final List<String> gestores;

  const CartaoTarefa({
    super.key,
    required this.tarefaId,
    required this.nome,
    required this.descricao,
    required this.finalizado,
    required this.iniciativaId,
    required this.responsaveis,
    required this.gestores,
  });

  @override
  State<CartaoTarefa> createState() => _CartaoTarefaState();
}

class _CartaoTarefaState extends State<CartaoTarefa> {
  late bool _finalizado;
  final TarefaService _service = TarefaService();

  @override
  void initState() {
    super.initState();
    _finalizado = widget.finalizado;
  }

  Future<void> _alterarStatus() async {
    final novoStatus = !_finalizado;

    // Atualiza UI imediatamente
    setState(() => _finalizado = novoStatus);

    // Persiste no Firestore
    await _service.updateTarefaFinalizado(
      id: widget.tarefaId,
      finalizado: novoStatus,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(
          _finalizado ? Icons.check_circle : Icons.radio_button_unchecked,
          color: _finalizado ? Colors.greenAccent : Colors.grey,
          size: 28,
        ),

        title: Text(
          widget.nome,
          style: theme.textTheme.titleMedium?.copyWith(
            decoration: _finalizado
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: theme.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),

        subtitle: Text(
          widget.descricao,
          style: theme.textTheme.bodyMedium?.copyWith(
            decoration: _finalizado
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: theme.colorScheme.onSurface.withOpacity(0.75),
          ),
        ),

        trailing: IconButton(
          icon: Icon(
            _finalizado ? Icons.undo : Icons.check,
            color: _finalizado ? Colors.orangeAccent : Colors.greenAccent,
          ),
          tooltip: _finalizado
              ? 'Marcar como pendente'
              : 'Marcar como finalizada',
          onPressed: _alterarStatus,
        ),
      ),
    );
  }
}
