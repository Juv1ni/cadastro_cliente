import 'dart:async';
import 'package:flutter/material.dart';
import '../controllers/client_controller.dart';
import '../core/app_routes.dart';
import '../models/client_model.dart';
import '../widgets/client_tile.dart';
import '../widgets/empty_state.dart';

class ClientsScreen extends StatefulWidget {
  const ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  final ctrl = ClientController();
  final searchCtrl = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    ctrl.load();
    searchCtrl.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      ctrl.search(searchCtrl.text);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    searchCtrl.dispose();
    ctrl.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete(ClientModel c) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Excluir cliente?'),
        content: Text('Tem certeza que deseja excluir "${c.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (ok == true && c.id != null) {
      await ctrl.remove(c.id!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ctrl,
      builder: (_, _) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          appBar: AppBar(title: const Text('Clientes')),
          floatingActionButton: FloatingActionButton(
            onPressed: () async {
              final saved = await Navigator.pushNamed(context, AppRoutes.form);
              if (saved == true) ctrl.search(searchCtrl.text);
            },
            child: const Icon(Icons.add),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                children: [
                  TextField(
                    controller: searchCtrl,
                    textInputAction: TextInputAction.search,
                    decoration: const InputDecoration(
                      labelText: 'Buscar',
                      hintText: 'Nome ou telefone',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (ctrl.loading) const LinearProgressIndicator(),
                  const SizedBox(height: 10),

                  if (ctrl.error != null)
                    EmptyState(title: 'Deu ruim', subtitle: ctrl.error!)
                  else if (ctrl.items.isEmpty)
                    const EmptyState(
                      title: 'Sem clientes',
                      subtitle: 'Toque no + para cadastrar o primeiro.',
                    )
                  else
                    ListView.separated(
                      itemCount: ctrl.items.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (_, i) {
                        final c = ctrl.items[i];
                        return ClientTile(
                          client: c,
                          onTap: () async {
                            final saved = await Navigator.pushNamed(
                              context,
                              AppRoutes.form,
                              arguments: c,
                            );
                            if (saved == true) ctrl.search(searchCtrl.text);
                          },
                          onDelete: () => _confirmDelete(c),
                        );
                      },
                    ),

                  // espaço extra pra ficar acima do teclado
                  SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
