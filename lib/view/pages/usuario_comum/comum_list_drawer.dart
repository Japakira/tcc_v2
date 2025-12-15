import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tcc_v2/controller/autenticacao_controller.dart';

class DrawerComum extends StatefulWidget {
  final int opcao;
  final Function(int) onItemTapped;

  const DrawerComum({
    super.key,
    required this.opcao,
    required this.onItemTapped,
  });

  @override
  State<DrawerComum> createState() => _DrawerComumState();
}

class _DrawerComumState extends State<DrawerComum> {
  final controller = Get.find<AutenticacaoController>();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // ---------------------------------------------------
        //                  BOTÃO SAIR
        // ---------------------------------------------------
        SizedBox(
          height: 70,
          child: InkWell(
            onTap: () => controller.logout(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.exit_to_app_outlined, color: Colors.white),
                SizedBox(width: 8),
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

        const Divider(color: Colors.white54),

        // ------------ ITEM 0 -------------
        ListTile(
          title: const Text(
            'Novo',
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Alegreya",
              fontSize: 20,
            ),
          ),
          selected: widget.opcao == 0,
          onTap: () {
            widget.onItemTapped(0);
            Navigator.pop(context);
          },
        ),

        // ------------ ITEM 1 -------------
        ListTile(
          title: const Text(
            'Em andamento',
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Alegreya",
              fontSize: 20,
            ),
          ),
          selected: widget.opcao == 1,
          onTap: () {
            widget.onItemTapped(1);
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
