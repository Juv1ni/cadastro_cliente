import 'package:flutter/material.dart';
import '../models/client_model.dart';
import '../core/app_colors.dart';

class ClientTile extends StatelessWidget {
  final ClientModel client;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const ClientTile({
    super.key,
    required this.client,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text(
          client.name,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: Text(
          client.phone +
              ((client.address ?? '').trim().isEmpty
                  ? ''
                  : ' • ${client.address}'),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: AppColors.subtext),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: onDelete,
          tooltip: 'Excluir',
        ),
      ),
    );
  }
}
