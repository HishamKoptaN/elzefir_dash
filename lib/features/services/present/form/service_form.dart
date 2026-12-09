import 'package:flutter/material.dart';

import '../../domain/service_entity.dart';
import 'service_form_controllers.dart';
import 'service_text_field.dart';

class ServiceForm extends StatefulWidget {
  const ServiceForm({super.key, this.service, required this.nextOrder});
  final ServiceEntity? service;
  final int nextOrder;
  @override
  State<ServiceForm> createState() => _ServiceFormState();
}

class _ServiceFormState extends State<ServiceForm> {
  final _formKey = GlobalKey<FormState>();
  late final _c = ServiceFormControllers(widget.service, widget.nextOrder);
  bool _available = true;

  @override
  void initState() {
    super.initState();
    _available = widget.service?.available ?? true;
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final price = num.tryParse(_c.price.text.trim());
    final order = int.tryParse(_c.order.text.trim());
    if (price == null || !price.isFinite || price < 0 || order == null) return;
    Navigator.pop(
      context,
      ServiceEntity(
        id: widget.service?.id ?? '',
        name: _c.name.text.trim(),
        title: _c.title.text.trim(),
        description: _c.description.text.trim(),
        price: price,
        priceUnit: _c.priceUnit.text.trim(),
        image: _c.image.text.trim(),
        available: _available,
        order: order,
        type: _c.type.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.service == null ? 'إضافة خدمة' : 'تعديل خدمة'),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                ServiceTextField(_c.name, 'name', required: true),
                ServiceTextField(_c.title, 'title'),
                ServiceTextField(_c.description, 'description', maxLines: 3),
                ServiceTextField(_c.price, 'price', numeric: true),
                ServiceTextField(_c.priceUnit, 'priceUnit'),
                ServiceTextField(_c.type, 'type'),
                ServiceTextField(_c.image, 'image'),
                ServiceTextField(
                  _c.order,
                  'order',
                  numeric: true,
                  integer: true,
                ),
                SwitchListTile(
                  value: _available,
                  title: const Text('available'),
                  onChanged: (value) => setState(() => _available = value),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton(onPressed: _submit, child: const Text('حفظ')),
      ],
    );
  }
}
