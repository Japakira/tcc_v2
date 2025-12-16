import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tcc_v2/models/usuario_model.dart';
import 'package:tcc_v2/services/auth_service.dart';
import 'package:tcc_v2/services/usuario_service.dart';

class AutenticacaoController extends GetxController {
  final AuthService authService = Get.put(AuthService());
  final email = TextEditingController();
  final senha = TextEditingController();

  Rxn<Usuario> usuarioAtual = Rxn<Usuario>();

  @override
  void onInit() {
    super.onInit();

    // Observa alterações no FirebaseAuth
    ever(authService.currentUserRx, (firebaseUser) {
      carregarUsuario();
    });

    carregarUsuario();
  }

  // ---------------------------------------------------------------------------
  // LOGIN
  // ---------------------------------------------------------------------------
  Future<void> login() async {
    await authService.login(email.text, senha.text);

    await carregarUsuario();
  }

  // ---------------------------------------------------------------------------
  // LOGOUT
  // ---------------------------------------------------------------------------
  Future<void> logout() async {
    await authService.logout();

    usuarioAtual.value = null;
  }

  // ---------------------------------------------------------------------------
  // CARREGAR USUÁRIO DO FIRESTORE
  // ---------------------------------------------------------------------------
  Future<void> carregarUsuario() async {
    final auth = Get.find<AuthService>();
    final String? emailUsuario = auth.currentUser?.email;

    if (emailUsuario == null) {
      usuarioAtual.value = null;
      return;
    }

    final listaUsuarios = await UsuarioService().getUsuarioByEmail(
      emailUsuario,
    );

    if (listaUsuarios.isEmpty) {
      usuarioAtual.value = null;
      return;
    }

    final usuario = listaUsuarios.first;

    usuarioAtual.value = usuario;
  }
}
