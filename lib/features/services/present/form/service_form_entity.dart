import 'package:image_picker/image_picker.dart';

import '../../data/service_image_uploader.dart';
import '../../domain/service_entity.dart';
import 'service_form_controllers.dart';

/// يحوّل قيم النموذج إلى كيان خدمة، رافعاً الصورة الجديدة إن اختيرت.
///
/// يعيد `null` عند سعر أو ترتيب غير صالح، أو عند فشل رفع الصورة بعد
/// تمرير الرسالة إلى [onImageError].
Future<ServiceEntity?> buildServiceEntity({
  required ServiceFormControllers controllers,
  required ServiceEntity? original,
  required bool available,
  required XFile? pickedImage,
  required void Function(String) onImageError,
}) async {
  final price = num.tryParse(controllers.price.text.trim());
  final order = int.tryParse(controllers.order.text.trim());
  if (price == null || !price.isFinite || price < 0 || order == null) {
    return null;
  }

  var image = controllers.image.text.trim();
  if (pickedImage != null) {
    try {
      image = await uploadServiceImage(pickedImage, original?.id ?? '');
    } catch (error) {
      onImageError('تعذر رفع الصورة: $error');
      return null;
    }
  }

  return ServiceEntity(
    id: original?.id ?? '',
    name: controllers.name.text.trim(),
    title: controllers.title.text.trim(),
    description: controllers.description.text.trim(),
    price: price,
    priceUnit: controllers.priceUnit.text.trim(),
    image: image,
    available: available,
    order: order,
    type: controllers.type.text.trim(),
  );
}
