import 'package:cloud_firestore/cloud_firestore.dart';

class Tarefa {
  final String id;
  final String tarefaNome;
  final String tarefaDescricao;
  final DateTime prazo;
  final List<String> responsaveis;
  final String iniciativaMae;

  Tarefa({
    required this.id,
    required this.tarefaNome,
    required this.tarefaDescricao,
    required this.prazo,
    required this.responsaveis,
    required this.iniciativaMae,
  });

  factory Tarefa.fromFirestore(Map<String, dynamic> data, String id) {
    final Timestamp timestamp = data['prazo'];

    return Tarefa(
      id: id,
      tarefaNome: data['tarefaNome'] ?? '',
      tarefaDescricao: data['tarefaDescricao'] ?? '',
      prazo: timestamp.toDate(), // 🔑 conversão centralizada
      responsaveis: List<String>.from(data['responsaveis'] ?? []),
      iniciativaMae: data['iniciativaMae'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'tarefaNome': tarefaNome,
      'tarefaDescricao': tarefaDescricao,
      'prazo': Timestamp.fromDate(prazo), // 🔑 volta para Timestamp
      'responsaveis': responsaveis,
      'iniciativaMae': iniciativaMae,
    };
  }
}
