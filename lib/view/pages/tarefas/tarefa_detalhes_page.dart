import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:tcc_v2/controller/autenticacao_controller.dart';

class PaginaDetalheTarefa extends StatefulWidget {
  final dynamic nome;
  final dynamic descricao;
  final dynamic gestores;
  final dynamic tarefaId;
  final dynamic iniciativaMae;
  final dynamic responsaveis; // lista de userIds

  const PaginaDetalheTarefa({
    super.key,
    this.nome,
    this.descricao,
    this.gestores,
    this.tarefaId,
    this.iniciativaMae,
    this.responsaveis,
  });

  @override
  State<PaginaDetalheTarefa> createState() => _PaginaDetalheTarefaState();
}

class _PaginaDetalheTarefaState extends State<PaginaDetalheTarefa> {
  final auth = Get.find<AutenticacaoController>();

  List<DocumentSnapshot> usuarios = [];
  bool carregandoUsuarios = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> carregarUsuarios() async {
    setState(() => carregandoUsuarios = true);

    final query = await FirebaseFirestore.instance
        .collection("Usuarios")
        .where("admin", isEqualTo: false)
        .get();

    setState(() {
      usuarios = query.docs;
      carregandoUsuarios = false;
    });
  }

  Future<void> removerResponsavel(String userId) async {
    await FirebaseFirestore.instance
        .collection("Tarefas")
        .doc(widget.tarefaId)
        .update({
          "responsaveis": FieldValue.arrayRemove([userId]),
        });

    setState(() {
      widget.responsaveis.remove(userId);
    });
  }

  Future<void> adicionarResponsaveis(List<String> selecionados) async {
    await FirebaseFirestore.instance
        .collection("Tarefas")
        .doc(widget.tarefaId)
        .update({"responsaveis": FieldValue.arrayUnion(selecionados)});

    for (final id in selecionados) {
      await FirebaseFirestore.instance.collection("Usuarios").doc(id).update({
        "iniciativasIds": FieldValue.arrayUnion([widget.iniciativaMae]),
      });
    }

    setState(() {
      widget.responsaveis.addAll(selecionados);
    });
  }

  Future<void> mostrarDialogoAdicionarResponsaveis() async {
    await carregarUsuarios();
    List<String> selecionados = [];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Selecionar responsáveis"),
          content: SizedBox(
            width: 350,
            height: 400,
            child: carregandoUsuarios
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: usuarios.length,
                    itemBuilder: (context, index) {
                      final user = usuarios[index];
                      final nome = user.get("nome") ?? "Sem nome";
                      return CheckboxListTile(
                        title: Text(nome),
                        value: selecionados.contains(user.id),
                        onChanged: (v) {
                          setState(() {
                            if (v == true) {
                              selecionados.add(user.id);
                            } else {
                              selecionados.remove(user.id);
                            }
                          });
                        },
                      );
                    },
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            TextButton(
              onPressed: () async {
                await adicionarResponsaveis(selecionados);
                Navigator.pop(context);
              },
              child: const Text("Ok"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = auth.usuarioAtual.value?.admin == true;
    final isGestor =
        widget.gestores != null &&
        widget.gestores.contains(auth.usuarioAtual.value?.id);

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.white),
        title: Text(
          widget.nome,
          style: const TextStyle(color: Colors.white, fontSize: 26),
        ),
      ),

      floatingActionButton: (isAdmin || isGestor)
          ? FloatingActionButton(
              onPressed: mostrarDialogoAdicionarResponsaveis,
              child: const Icon(Icons.person_add),
            )
          : null,

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color(0xFFF7F3F0),
            ),
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(15),
            child: Text(
              widget.descricao,
              style: const TextStyle(color: Colors.black, fontSize: 16),
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(left: 15, top: 10),
            child: Text(
              "Responsáveis:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: widget.responsaveis.length,
              itemBuilder: (context, index) {
                final userId = widget.responsaveis[index];

                return FutureBuilder<DocumentSnapshot>(
                  future: FirebaseFirestore.instance
                      .collection("Usuarios")
                      .doc(userId)
                      .get(),
                  builder: (context, snap) {
                    if (!snap.hasData) {
                      return const ListTile(title: Text("Carregando..."));
                    }

                    final userData = snap.data!;
                    final nome = userData.get("nome") ?? "Sem nome";
                    final foto = userData.get("fotoPerfil");

                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: foto != null
                            ? NetworkImage(foto)
                            : null,
                        child: foto == null ? const Icon(Icons.person) : null,
                      ),
                      title: Text(nome),
                      trailing: (isAdmin || isGestor)
                          ? IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => removerResponsavel(userId),
                            )
                          : null,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
