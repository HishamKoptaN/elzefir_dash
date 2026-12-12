import 'package:form_inputs/form_inputs.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/config/cloudinary_config.dart';
import '../../../../../core/di/dependency_injection.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../../core/services/cloudinary_image_uploader.dart';
import '../../../../core/errors/models/error_info.dart';
import '../../../../core/utils/image_file_extension.dart';
import '../entities/product_entity.dart';
import '../entities/product_upsert_req_entity.dart';
import '../repo/products_repo.dart';

@singleton
class ProductsUseCase {
  final ProductsRepo productsRepo;
  ProductsUseCase({required this.productsRepo});
  Future<ApiResult<List<ProductEntity>>> get() async {
    return await productsRepo.get();
  }

  Future<ApiResult<void>> delete(int id) async {
    return await productsRepo.delete(id);
  }

  /// Save a product, uploading a freshly picked image first when there is one.
  ///
  /// The picked image is uploaded to Cloudinary, and the path it returns is
  /// what gets written to Firestore as the product image.
  Future<ApiResult<ProductEntity>> upsert({
    required ProductUpsertReqEntity req,
  }) async {
    final image = req.imageFile?.value;
    if (image == null) {
      return await productsRepo.upsert(req: req);
    }

    final String extension;
    try {
      extension = imageFileExtension(image);
    } on FormatException {
      return ApiResult.failure(
        errorInfo: const ErrorInfo(
          message: 'تعذّر تحديد نوع الصورة، اختر ملف صورة بصيغة معروفة',
        ),
      );
    }

    if (!CloudinaryConfig.isConfigured) {
      return ApiResult.failure(
        errorInfo: const ErrorInfo(
          message: 'إعدادات رفع الصور إلى Cloudinary غير مكتملة',
        ),
      );
    }
    final fileName =
        'product-${req.id ?? 'new'}-${DateTime.now().millisecondsSinceEpoch}.$extension';
    try {
      final uploaded = await getIt<CloudinaryImageUploader>().upload(
        directory: 'products',
        fileName: fileName,
        image: image,
      );
      return await productsRepo.upsert(
        req: req.copyWith(
          imageUrl: GenericFormInput.dirty(value: uploaded.filePath),
        ),
      );
    } catch (e) {
      return ApiResult.failure(
        errorInfo: ErrorInfo(message: 'فشل رفع صورة المنتج إلى Cloudinary: $e'),
      );
    }
  }
}
