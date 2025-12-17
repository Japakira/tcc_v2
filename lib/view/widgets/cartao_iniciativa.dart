import 'package:flutter/material.dart';
import 'package:tcc_v2/view/pages/tarefas/tarefas_lista_page.dart';

class CartaoIniciativa extends StatelessWidget {
  final String iniciativaId;
  final String nome;
  final String descricao;
  final bool finalizado;
  final List<String> gestores;
  final List<String>? responsaveis;

  const CartaoIniciativa({
    super.key,
    required this.iniciativaId,
    required this.nome,
    required this.descricao,
    required this.finalizado,
    required this.gestores,
    this.responsaveis,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      color: theme.cardColor, // 🔹 respeita dark/light theme
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => PaginaListaTarefas(
                iniciativaId: iniciativaId,
                iniciativaNome: nome,
                iniciativaDescricao: descricao,
                gestores: gestores,
                finalizado: finalizado,
                responsaveis: responsaveis,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Indicador de status
              Container(
                width: 10,
                height: 10,
                margin: const EdgeInsets.only(top: 6, right: 12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: finalizado ? Colors.greenAccent : Colors.orangeAccent,
                ),
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 Título
                    Text(
                      nome,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // 🔹 Descrição
                    Text(
                      descricao,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.75),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // 🔹 Rodapé
                    Row(
                      children: [
                        Icon(
                          Icons.people,
                          size: 16,
                          color: theme.colorScheme.onSurface.withOpacity(0.7),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${gestores.length} gestor(es)',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Icon(
                Icons.chevron_right,
                size: 28,
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
