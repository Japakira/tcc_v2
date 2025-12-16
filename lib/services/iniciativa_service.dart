// ignore_for_file: empty_catches

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tcc_v2/models/iniciativa_model.dart';

class IniciativaService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// --------------------------------------------------------------------------
  /// BUSCAR iniciativas por lista de IDs
  /// --------------------------------------------------------------------------
  Future<List<Iniciativa>> getIniciativaByIds(List<String> ids) async {
    if (ids.isEmpty) return [];

    try {
      final query = _db
          .collection('Iniciativas')
          .where(FieldPath.documentId, whereIn: ids);

      final snapshot = await query.get();

      // LOG DETALHADO DOS DOCUMENTOS RECEBIDOS
      // ignore: unused_local_variable
      for (var doc in snapshot.docs) {}

      final iniciativas = snapshot.docs.map((doc) {
        final iniciativa = Iniciativa.fromFirestore(doc);

        return iniciativa;
      }).toList();

      return iniciativas;
    } catch (e) {
      return [];
    }
  }

  /// --------------------------------------------------------------------------
  /// BUSCAR todas as iniciativas
  /// --------------------------------------------------------------------------
  Future<List<Iniciativa>> getAllIniciativas() async {
    try {
      final snapshot = await _db.collection('Iniciativas').get();

      return snapshot.docs.map((doc) => Iniciativa.fromFirestore(doc)).toList();
    } catch (e) {
      return [];
    }
  }

  /// --------------------------------------------------------------------------
  /// CRIAR nova iniciativa
  /// gestores = lista de IDs de usuários responsáveis
  /// --------------------------------------------------------------------------
  Future<String?> addNovaIniciativa({
    required String iniciativaNome,
    required String iniciativaDescricao,
    required List<String> gestores,
  }) async {
    try {
      final data = {
        'iniciativaNome': iniciativaNome,
        'iniciativaDescricao': iniciativaDescricao,
        'finalizado': false,
        'gestores': gestores,
      };

      final docRef = await _db.collection('Iniciativas').add(data);

      await docRef.update({'id': docRef.id});

      return docRef.id;
    } catch (e) {
      return null;
    }
  }

  /// --------------------------------------------------------------------------
  /// Atualizar iniciativa
  /// --------------------------------------------------------------------------
  Future<void> updateIniciativa(String id, Map<String, dynamic> data) async {
    try {
      await _db.collection('Iniciativas').doc(id).update(data);
    } catch (e) {}
  }

  /// --------------------------------------------------------------------------
  /// Deletar iniciativa
  /// --------------------------------------------------------------------------
  Future<void> deleteIniciativa(String id) async {
    try {
      await _db.collection('Iniciativas').doc(id).delete();
    } catch (e) {}
  }
}
