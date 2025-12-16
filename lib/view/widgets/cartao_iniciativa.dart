import 'package:flutter/material.dart';
import 'package:tcc_v2/view/pages/tarefas/tarefas_lista_page.dart';

class CartaoIniciativa extends StatefulWidget {
  final String iniciativaId;
  final String nome;
  final String descricao;
  final bool finalizado;
  final List<String> gestores;

  const CartaoIniciativa({
    super.key,
    required this.iniciativaId,
    required this.nome,
    required this.descricao,
    this.finalizado = false,
    required this.gestores,
  });

  @override
  State<CartaoIniciativa> createState() => _CartaoIniciativaState();
}

class _CartaoIniciativaState extends State<CartaoIniciativa> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PaginaListaTarefas(
                iniciativaId: widget.iniciativaId,
                iniciativaNome: widget.nome,
                iniciativaDescricao: widget.descricao,
                gestores: widget.gestores,
                finalizado: widget.finalizado,
              ),
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(15),
          height: 140,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color(0xFFF7F3F0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.nome,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Alegreya',
                  fontSize: 25,
                  color: Color(0xFF253334),
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                widget.descricao,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Alegreya',
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
