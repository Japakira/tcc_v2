import 'package:get/get.dart';
import '../models/usuario_model.dart';
import '../services/usuario_service.dart';

class TarefaController extends GetxController {
  final UsuarioService _usuarioService = UsuarioService();

  final usuarios = <Usuario>[].obs;
  final carregando = false.obs;

  Future<void> carregarResponsaveis(List<String> ids) async {
    carregando.value = true;

    try {
      usuarios.value = await _usuarioService.getUsuariosByIds(ids);
    } finally {
      carregando.value = false;
    }
  }

  void removerResponsavelLocal(String userId) {
    usuarios.removeWhere((u) => u.id == userId);
  }
}
