// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tcc_v2/models/tarefa_model.dart';

class TarefaService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// --------------------------------------------------------------------------
  /// BUSCAR tarefas por ID da iniciativa mãe
  /// --------------------------------------------------------------------------
  Future<List<Tarefa>> getTarefasById(String iniciativaId) async {
    try {
      print("🔍 [TarefaService] getTarefasById chamado");
      print("➡️ Iniciativa ID recebido: $iniciativaId");

      final snapshot = await _db
          .collection('Tarefas')
          .where('iniciativaMae', isEqualTo: iniciativaId)
          .get();

      print("📥 Documentos retornados: ${snapshot.docs.length}");

      if (snapshot.docs.isEmpty) {
        print("⚠️ Nenhuma tarefa encontrada.");
        return [];
      }

      final tarefas = snapshot.docs.map((doc) {
        final tarefa = Tarefa.fromFirestore(doc.data(), doc.id);

        print("✔️ [Tarefa Convertida]");
        print("ID: ${tarefa.id}");
        print("Nome: ${tarefa.tarefaNome}");
        print("Descrição: ${tarefa.tarefaDescricao}");
        print("Prazo: ${tarefa.prazo}");
        print("Iniciativa Mãe: ${tarefa.iniciativaMae}");
        print("Responsáveis: ${tarefa.responsaveis}");

        return tarefa;
      }).toList();

      return tarefas;
    } catch (e, stack) {
      print("❌ Erro getTarefasById: $e");
      print(stack);
      return [];
    }
  }

  /// --------------------------------------------------------------------------
  /// ADICIONAR nova tarefa
  /// --------------------------------------------------------------------------
  Future<String?> addTarefa({required Map<String, dynamic> tarefaData}) async {
    try {
      print("🟦 [addTarefa] Dados recebidos:");
      print(tarefaData);

      final docRef = await _db.collection('Tarefas').add(tarefaData);

      await docRef.update({'id': docRef.id});

      print("🟩 Tarefa criada com ID: ${docRef.id}");
      return docRef.id;
    } catch (e, stack) {
      print("❌ Erro addTarefa: $e");
      print(stack);
      return null;
    }
  }

  /// --------------------------------------------------------------------------
  /// ATUALIZAR lista de responsáveis
  /// --------------------------------------------------------------------------
  Future<void> updateTarefaResponsaveis({
    required String id,
    required List<String> responsaveis,
  }) async {
    try {
      print("👥 Atualizando responsáveis da tarefa $id");
      print("➡️ Lista enviada: $responsaveis");

      await _db.collection('Tarefas').doc(id).update({
        'responsaveis': responsaveis,
      });

      print("🟩 Responsáveis atualizados com sucesso.");
    } catch (e, stack) {
      print("❌ Erro updateTarefaResponsaveis: $e");
      print(stack);
    }
  }
}
