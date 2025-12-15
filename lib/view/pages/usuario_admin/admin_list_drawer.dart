import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tcc_v2/controller/autenticacao_controller.dart';

class DrawerAdmin extends StatefulWidget {
  final int opcao;
  final Function(int) onItemTapped;

  const DrawerAdmin({
    super.key,
    required this.opcao,
    required this.onItemTapped,
  });

  @override
  State<DrawerAdmin> createState() => _DrawerAdminState();
}

class _DrawerAdminState extends State<DrawerAdmin> {
  final controller = Get.find<AutenticacaoController>();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // ===================== BOTÃO SAIR =====================
        SizedBox(
          height: 70,
          child: InkWell(
            onTap: () => controller.logout(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: const [
                SizedBox(width: 16),
                Icon(Icons.exit_to_app_outlined, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  "Sair",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Alegreya",
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ),

        // ===================== ITEM 2 — USUÁRIO =====================
        ListTile(
          title: const Text(
            'Usuário',
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Alegreya",
              fontSize: 20,
            ),
          ),
          selected: widget.opcao == 2,
          onTap: () {
            widget.onItemTapped(2);
            Navigator.pop(context);
          },
        ),

        // ===================== ITEM 3 — INICIATIVA =====================
        ListTile(
          title: const Text(
            'Iniciativa',
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Alegreya",
              fontSize: 20,
            ),
          ),
          selected: widget.opcao == 3,
          onTap: () {
            widget.onItemTapped(3);
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
