import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/categories/domain/entities/categories_res_entity.dart';
import 'package:alzefr_dash/features/categories/domain/entities/category_upsert_req_entity.dart';
import 'package:alzefr_dash/features/categories/domain/repo/categories_repo.dart';

class FakeCategoriesRepo implements CategoriesRepo {
  @override
  Future<ApiResult<List<CategoryEntity>>> get() async =>
      const ApiResult.success(data: []);

  @override
  Future<ApiResult<CategoryEntity>> upsert({
    required CategoryUpsertReqEntity req,
  }) async => const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> delete(int id) async =>
      const ApiResult.success(data: null);
}
