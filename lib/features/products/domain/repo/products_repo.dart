import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/products/domain/entities/product_entity.dart';
import 'package:alzefr_dash/features/products/domain/entities/product_upsert_req_entity.dart';

abstract class ProductsRepo {
  Future<ApiResult<List<ProductEntity>>> get();

  /// Persist the product, image path included, in Firestore.
  Future<ApiResult<ProductEntity>> upsert({
    required ProductUpsertReqEntity req,
  });

  Future<ApiResult<void>> delete(int id);
}
