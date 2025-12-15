import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tcc_v2/view/pages/tarefas/tarefa_detalhes_page.dart';

class CartaoTarefa extends StatefulWidget {
  final dynamic id;
  final String nome;
  final String descricao;
  final String iniciativaMae;
  final List<dynamic>? responsaveis; // lista de URLs ou nomes/iniciais
  final dynamic prazo; // DateTime | String | Timestamp

  const CartaoTarefa({
    super.key,
    this.id,
    required this.nome,
    required this.descricao,
    required this.iniciativaMae,
    this.responsaveis,
    this.prazo,
  });

  @override
  State<CartaoTarefa> createState() => _CartaoTarefaState();
}

class _CartaoTarefaState extends State<CartaoTarefa> {
  // -----------------------------------------------------
  // Formata a data para dd/MM/yyyy com tratamento seguro
  // -----------------------------------------------------
  String formatarPrazo(dynamic prazo) {
    if (prazo == null) return "";

    try {
      DateTime data;

      if (prazo is DateTime) {
        data = prazo;
      } else if (prazo is String) {
        final parsed = DateTime.tryParse(prazo);
        if (parsed == null) return "";
        data = parsed;
      } else if (prazo is Timestamp) {
        data = prazo.toDate();
      } else if (prazo is num) {
        // epoch milliseconds ou seconds: tenta adivinhar
        if (prazo > 1000000000000) {
          data = DateTime.fromMillisecondsSinceEpoch(prazo.toInt());
        } else {
          data = DateTime.fromMillisecondsSinceEpoch((prazo.toInt() * 1000));
        }
      } else {
        return "";
      }

      // usa intl para formatar
      return DateFormat("dd/MM/yyyy").format(data);
    } catch (_) {
      return "";
    }
  }

  // -----------------------------------------------------
  // Constrói avatares dos responsáveis (overlapping)
  // -----------------------------------------------------
  List<Widget> buildResponsaveisAvatars() {
    final list = widget.responsaveis ?? [];

    if (list.isEmpty) return [];

    // limita o número mostrado para evitar overflow (ex.: 5)
    final mostrar = list.length > 5 ? 5 : list.length;

    List<Widget> avatares = [];

    for (int i = 0; i < mostrar; i++) {
      final r = list[i];
      Widget avatarInner;

      if (r is String && r.startsWith('http')) {
        avatarInner = CircleAvatar(
          radius: 15,
          backgroundImage: NetworkImage(r),
        );
      } else if (r is String) {
        // assume é um nome ou inicial
        final inicial = r.isNotEmpty ? r.trim()[0].toUpperCase() : '?';
        avatarInner = CircleAvatar(
          radius: 15,
          child: Text(inicial, style: const TextStyle(fontSize: 14)),
        );
      } else {
        // fallback
        avatarInner = const CircleAvatar(
          radius: 15,
          child: Icon(Icons.person, size: 16),
        );
      }

      avatares.add(
        Positioned(
          left: (i * 22).toDouble(),
          child: CircleAvatar(
            radius: 17,
            backgroundColor: Colors.white,
            child: avatarInner,
          ),
        ),
      );
    }

    if (list.length > mostrar) {
      // adiciona um "+N" no final
      final overflowCount = list.length - mostrar;
      avatares.add(
        Positioned(
          left: (mostrar * 22).toDouble(),
          child: CircleAvatar(
            radius: 17,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 15,
              child: Text(
                "+$overflowCount",
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ),
        ),
      );
    }

    return avatares;
  }

  @override
  Widget build(BuildContext context) {
    final prazoFormatado = formatarPrazo(widget.prazo);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFFF7F3F0),
      ),
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(15),
      height: 150,
      width: double.infinity,
      child: Stack(
        children: [
          // Conteúdo principal (título, descrição, avatares)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaginaDetalheTarefa(
                        nome: widget.nome,
                        descricao: widget.descricao,
                      ),
                    ),
                  );
                },
                child: Text(
                  widget.nome,
                  style: const TextStyle(
                    fontSize: 25,
                    color: Color(0xFF253334),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.descricao,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),
              // Avatares sobrepostos
              SizedBox(
                height: 35,
                child: Stack(children: buildResponsaveisAvatars()),
              ),
            ],
          ),

          // Prazo no canto inferior direito
          if (prazoFormatado.isNotEmpty)
            Positioned(
              bottom: 0,
              right: 0,
              child: Row(
                children: [
                  const Icon(Icons.calendar_today, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    prazoFormatado,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
