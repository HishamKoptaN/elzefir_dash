import '../../../../../../core/networking/api_result.dart';
import '../entities/categories_res_entity.dart';
import '../entities/category_upsert_req_entity.dart';

abstract class CategoriesRepo {
  Future<ApiResult<List<CategoryEntity>>> get();

  /// Persist the category, image path included, in Firestore.
  Future<ApiResult<CategoryEntity>> upsert({
    required CategoryUpsertReqEntity req,
  });

  Future<ApiResult<void>> delete(int id);
}
