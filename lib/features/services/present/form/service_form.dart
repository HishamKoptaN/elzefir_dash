import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import '../../domain/service_entity.dart';
import 'service_form_controllers.dart';
import 'service_form_entity.dart';
import 'service_form_fields.dart';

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
  late bool _available = widget.service?.available ?? true;
  bool _saving = false;
  XFile? _pickedImage;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final entity = await buildServiceEntity(
      controllers: _c,
      original: widget.service,
      available: _available,
      pickedImage: _pickedImage,
      onImageError: (message) {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(message)));
        }
      },
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (entity != null) Navigator.pop(context, entity);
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
            child: ServiceFormFields(
              controllers: _c,
              pickedImage: _pickedImage,
              onImagePicked: (file) => setState(() => _pickedImage = file),
              available: _available,
              onAvailableChanged: (value) {
                setState(() => _available = value);
              },
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: _saving
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('حفظ'),
        ),
      ],
    );
  }
}
