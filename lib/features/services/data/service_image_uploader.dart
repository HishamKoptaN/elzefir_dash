import 'package:image_picker/image_picker.dart';

import '../../../core/di/dependency_injection.dart';
import '../../../core/services/cloudinary_image_uploader.dart';
import '../../../core/utils/image_file_extension.dart';

/// يرفع صورة الخدمة إلى Cloudinary ويعيد رابطها العام الجاهز للتخزين.
Future<String> uploadServiceImage(XFile image, String serviceId) async {
  final extension = imageFileExtension(image);
  final id = serviceId.isEmpty ? 'new' : serviceId;
  final fileName =
      'service-$id-${DateTime.now().millisecondsSinceEpoch}.$extension';
  final uploaded = await getIt<CloudinaryImageUploader>().upload(
    directory: 'services',
    fileName: fileName,
    image: image,
  );
  final publicUrl = uploaded.publicUrl;
  if (publicUrl == null || publicUrl.isEmpty) {
    throw const FormatException('Cloudinary did not return a public url');
  }
  return publicUrl;
}
