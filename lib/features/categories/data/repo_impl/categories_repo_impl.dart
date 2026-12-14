import 'package:injectable/injectable.dart';
import '../../../../core/errors/error_handler.dart';
import '../../data/data_sources/categories_data_src.dart';
import '../../data/mapper/categories_mapper.dart';
import '../../domain/entities/categories_res_entity.dart';
import '../../domain/entities/category_upsert_req_entity.dart';
import '../../domain/repo/categories_repo.dart';
import '../../../../core/networking/api_result.dart';

@Singleton(as: CategoriesRepo)
class CategoriesRepoImpl implements CategoriesRepo {
  final CategoriesDataSrc categoriesDataSrc;
  CategoriesRepoImpl(this.categoriesDataSrc);

  @override
  Future<ApiResult<List<CategoryEntity>>> get() async {
    try {
      final categories = await categoriesDataSrc.get();
      return ApiResult.success(
        data: categories.map((e) => e.toEntity()).toList(),
      );
    } catch (e, s) {
      return ApiResult.failure(errorInfo: ErrorHandler.handle(e, s));
    }
  }

  @override
  Future<ApiResult<CategoryEntity>> upsert({
    required CategoryUpsertReqEntity req,
  }) async {
    try {
      final res = await categoriesDataSrc.upsert(req.toModel());
      return ApiResult.success(data: res.toEntity());
    } catch (e, s) {
      return ApiResult.failure(errorInfo: ErrorHandler.handle(e, s));
    }
  }

  @override
  Future<ApiResult<void>> delete(int id) async {
    try {
      await categoriesDataSrc.delete(id);
      return const ApiResult.success(data: null);
    } catch (e, s) {
      return ApiResult.failure(errorInfo: ErrorHandler.handle(e, s));
    }
  }
}
