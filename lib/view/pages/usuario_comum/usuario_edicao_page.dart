import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tcc_v2/controller/autenticacao_controller.dart';

class UsuarioEdicao extends StatelessWidget {
  const UsuarioEdicao({super.key});

  /// --------------------------------------------------------------------------
  /// Selecionar imagem da galeria ou câmera
  /// --------------------------------------------------------------------------
  Future<void> _selecionarImagem(ImageSource source) async {
    final picker = ImagePicker();

    final pickedFile = await picker.pickImage(source: source, imageQuality: 75);

    if (pickedFile != null) {
      // 🔹 Neste momento apenas feedback visual
      // 🔹 Upload / persistência pode ser feito depois
      Get.snackbar(
        "Imagem selecionada",
        "Imagem carregada com sucesso",
        snackPosition: SnackPosition.BOTTOM,
      );

      // Exemplo futuro:
      // final controller = Get.find<AutenticacaoController>();
      // await controller.atualizarImagemUsuario(File(pickedFile.path));
    }
  }

  /// --------------------------------------------------------------------------
  /// BottomSheet com opções de imagem
  /// --------------------------------------------------------------------------
  void _abrirOpcoesImagem() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Escolher da galeria"),
              onTap: () {
                Get.back();
                _selecionarImagem(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Usar câmera"),
              onTap: () {
                Get.back();
                _selecionarImagem(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AutenticacaoController>();

    return Obx(() {
      final usuario = controller.usuarioAtual.value;

      if (usuario == null) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      final imagem = usuario.imagemUrl.isNotEmpty
          ? usuario.imagemUrl
          : 'assets/images/avatar/avatar_blank.png';

      return Scaffold(
        appBar: AppBar(title: Text(usuario.usuarioNome), centerTitle: true),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // ================= AVATAR =================
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: imagem.startsWith("http")
                        ? NetworkImage(imagem)
                        : AssetImage(imagem) as ImageProvider,
                  ),

                  Positioned(
                    bottom: 0,
                    right: 4,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.teal,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          usuario.imagemUrl.isEmpty
                              ? Icons.add_a_photo
                              : Icons.edit,
                          size: 18,
                          color: Colors.white,
                        ),
                        onPressed: _abrirOpcoesImagem,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
              const Divider(),
              const SizedBox(height: 15),

              // ================= EMAIL =================
              Row(
                children: [
                  const Icon(Icons.email, size: 26),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      usuario.usuarioEmail,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ================= PERFIL =================
              Row(
                children: [
                  Icon(usuario.admin ? Icons.shield : Icons.person, size: 26),
                  const SizedBox(width: 10),
                  Text(
                    usuario.admin ? "Administrador" : "Usuário Comum",
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),

              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 30),

              // ================= ALTERAR SENHA =================
              ElevatedButton.icon(
                onPressed: () {
                  Get.snackbar(
                    "Senha",
                    "Função para alterar senha será implementada",
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                icon: const Icon(Icons.lock),
                label: const Text(
                  "Alterar Senha",
                  style: TextStyle(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
