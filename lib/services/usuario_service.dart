import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/usuario_model.dart';

class UsuarioService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  static const String _collectionName = 'Usuarios';

  CollectionReference<Map<String, dynamic>> get _collection =>
      _db.collection(_collectionName);

  // ---------------------------------------------------------------------------
  // BUSCAR USUÁRIO POR EMAIL
  // ---------------------------------------------------------------------------
  Future<List<Usuario>> getUsuarioByEmail(String email) async {
    final querySnapshot = await _collection
        .where('email', isEqualTo: email)
        .limit(1)
        .get();

    return querySnapshot.docs
        .map((doc) => Usuario.fromFirestore(doc.data(), doc.id))
        .toList();
  }

  // ---------------------------------------------------------------------------
  // BUSCAR USUÁRIOS POR LISTA DE IDS (OTIMIZADO - LIMITE FIRESTORE)
  // ---------------------------------------------------------------------------
  Future<List<Usuario>> getUsuariosByIds(List<String> ids) async {
    if (ids.isEmpty) return [];

    // Firestore aceita no máximo 10 IDs por whereIn
    final List<List<String>> batches = [];

    for (int i = 0; i < ids.length; i += 10) {
      batches.add(ids.sublist(i, i + 10 > ids.length ? ids.length : i + 10));
    }

    final List<Usuario> usuarios = [];

    for (final batch in batches) {
      final snapshot = await _collection
          .where(FieldPath.documentId, whereIn: batch)
          .get();

      usuarios.addAll(
        snapshot.docs.map((doc) => Usuario.fromFirestore(doc.data(), doc.id)),
      );
    }

    return usuarios;
  }
}
