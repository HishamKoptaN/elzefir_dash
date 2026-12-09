import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/core/services/presigned_image_uploader.dart';
import 'package:alzefr_dash/features/categories/domain/entities/categories_res_entity.dart';
import 'package:alzefr_dash/features/categories/domain/entities/category_upsert_req_entity.dart';
import 'package:alzefr_dash/features/categories/domain/repo/categories_repo.dart';
import 'package:alzefr_dash/features/profile/domain/entities/presigned_url_entity.dart';
import 'package:image_picker/image_picker.dart';

class FakeCategoriesRepo implements CategoriesRepo {
  @override
  Future<ApiResult<List<CategoryEntity>>> get() async =>
      const ApiResult.success(data: []);

  @override
  Future<ApiResult<PresignedUrlEntity>> presignedImageUrl({
    required String extension,
    required String categoryId,
  }) async => const ApiResult.success(data: null);

  @override
  Future<ApiResult<UploadedImage>> uploadImage({
    required PresignedUrlEntity link,
    required XFile image,
  }) async => const ApiResult.success(data: null);

  @override
  Future<ApiResult<CategoryEntity>> upsert({
    required CategoryUpsertReqEntity req,
  }) async => const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> delete(int id) async =>
      const ApiResult.success(data: null);
}
