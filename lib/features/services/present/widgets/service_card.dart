import 'package:material_ui/material_ui.dart';

import '../../domain/service_entity.dart';

class ServiceCard extends StatelessWidget {
  const ServiceCard({
    super.key,
    required this.service,
    required this.canMoveUp,
    required this.canMoveDown,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onEdit,
    required this.onDelete,
    required this.onAvailableChanged,
  });

  final ServiceEntity service;
  final bool canMoveUp;
  final bool canMoveDown;
  final VoidCallback onMoveUp;
  final VoidCallback onMoveDown;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ValueChanged<bool> onAvailableChanged;

  /// سطر وصفي نصي: العنوان والسعر والنوع والترتيب والحالة دون أي صورة.
  String get _subtitle {
    final price = [
      service.price,
      service.priceUnit,
    ].where((part) => part.toString().trim().isNotEmpty).join(' ');
    return [
      if (service.title.trim().isNotEmpty) service.title,
      if (price.isNotEmpty) price,
      if (service.type.trim().isNotEmpty) service.type,
      'ترتيب ${service.order}',
      service.available ? 'متاحة' : 'موقوفة',
    ].join(' • ');
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(service.name.trim().isEmpty ? service.title : service.name),
        subtitle: Text(_subtitle),
        leading: Switch(
          value: service.available,
          onChanged: onAvailableChanged,
        ),
        trailing: Wrap(
          children: [
            IconButton(
              tooltip: 'لأعلى',
              onPressed: canMoveUp ? onMoveUp : null,
              icon: const Icon(Icons.arrow_upward),
            ),
            IconButton(
              tooltip: 'لأسفل',
              onPressed: canMoveDown ? onMoveDown : null,
              icon: const Icon(Icons.arrow_downward),
            ),
            IconButton(
              tooltip: 'تعديل',
              onPressed: onEdit,
              icon: const Icon(Icons.edit),
            ),
            IconButton(
              tooltip: 'حذف',
              onPressed: onDelete,
              icon: const Icon(Icons.delete),
            ),
          ],
        ),
      ),
    );
  }
}
