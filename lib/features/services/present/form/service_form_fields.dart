import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/widgets/forms/image_picker_field.dart';
import 'service_form_controllers.dart';
import 'service_text_field.dart';

class ServiceFormFields extends StatelessWidget {
  const ServiceFormFields({
    super.key,
    required this.controllers,
    required this.pickedImage,
    required this.onImagePicked,
    required this.available,
    required this.onAvailableChanged,
  });

  final ServiceFormControllers controllers;
  final XFile? pickedImage;
  final ValueChanged<XFile> onImagePicked;
  final bool available;
  final ValueChanged<bool> onAvailableChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ServiceTextField(controllers.name, 'name', required: true),
        ServiceTextField(controllers.title, 'title'),
        ServiceTextField(controllers.description, 'description', maxLines: 3),
        ServiceTextField(controllers.price, 'price', numeric: true),
        ServiceTextField(controllers.priceUnit, 'priceUnit'),
        ServiceTextField(controllers.type, 'type'),
        ImagePickerField(
          label: 'صورة الخدمة',
          image: pickedImage?.path ?? controllers.image.text,
          onPicked: onImagePicked,
        ),
        ServiceTextField(
          controllers.order,
          'order',
          numeric: true,
          integer: true,
        ),
        SwitchListTile(
          value: available,
          title: const Text('available'),
          onChanged: onAvailableChanged,
        ),
      ],
    );
  }
}
