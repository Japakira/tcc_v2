// class Usuario {
//   final String id;
//   final String usuarioNome;
//   final String usuarioEmail;
//   final bool admin;
//   final List<String> iniciativasIds;
//   final String fotoPerfil; // novo campo

//   Usuario({
//     required this.id,
//     required this.usuarioNome,
//     required this.usuarioEmail,
//     required this.admin,
//     required this.iniciativasIds,
//     required this.fotoPerfil,
//   });

//   factory Usuario.fromMap(Map<String, dynamic> data, String documentId) {
//     return Usuario(
//       id: documentId,
//       usuarioNome: data['usuarioNome'] ?? '',
//       usuarioEmail: data['usuarioEmail'] ?? '',
//       admin: data['admin'] ?? false,
//       iniciativasIds: List<String>.from(data['iniciativasIds'] ?? []),
//       fotoPerfil: data['fotoPerfil'] ?? '', // novo
//     );
//   }

//   Map<String, dynamic> toMap() {
//     return {
//       'usuarioNome': usuarioNome,
//       'usuarioEmail': usuarioEmail,
//       'admin': admin,
//       'iniciativasIds': iniciativasIds,
//       'fotoPerfil': fotoPerfil, // novo
//     };
//   }
// }

class Usuario {
  final String id;
  final String usuarioNome;
  final String usuarioEmail;
  final bool admin;
  final List<String> iniciativasIds;
  final String? fotoPerfil;

  const Usuario({
    required this.id,
    required this.usuarioNome,
    required this.usuarioEmail,
    required this.admin,
    required this.iniciativasIds,
    this.fotoPerfil,
  });

  // ---------------------------------------------------------------------------
  // FACTORY PARA FIRESTORE (USADO PELO SERVICE)
  // ---------------------------------------------------------------------------
  factory Usuario.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Usuario(
      id: documentId,
      usuarioNome: data['usuarioNome'] ?? '',
      usuarioEmail: data['usuarioEmail'] ?? '',
      admin: data['admin'] ?? false,
      iniciativasIds: List<String>.from(data['iniciativasIds'] ?? <String>[]),
      fotoPerfil: data['fotoPerfil'],
    );
  }

  // ---------------------------------------------------------------------------
  // FACTORY GENÉRICO (MAPA)
  // ---------------------------------------------------------------------------
  factory Usuario.fromMap(Map<String, dynamic> data, String documentId) {
    return Usuario.fromFirestore(data, documentId);
  }

  // ---------------------------------------------------------------------------
  // SERIALIZAÇÃO
  // ---------------------------------------------------------------------------
  Map<String, dynamic> toMap() {
    return {
      'usuarioNome': usuarioNome,
      'usuarioEmail': usuarioEmail,
      'admin': admin,
      'iniciativasIds': iniciativasIds,
      'fotoPerfil': fotoPerfil,
    };
  }
}
