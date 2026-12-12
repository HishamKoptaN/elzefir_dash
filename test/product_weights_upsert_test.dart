import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/products/domain/entities/product_entity.dart';
import 'package:alzefr_dash/features/products/domain/entities/product_upsert_req_entity.dart';
import 'package:alzefr_dash/features/products/domain/repo/products_repo.dart';
import 'package:alzefr_dash/features/products/domain/use_cases/products_use_cases.dart';
import 'package:alzefr_dash/features/products/present/blocs/product_upsert_bloc/product_upsert_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:form_inputs/form_inputs.dart';

class _FakeProductsRepo implements ProductsRepo {
  ProductUpsertReqEntity? lastUpsert;

  @override
  Future<ApiResult<List<ProductEntity>>> get() async =>
      const ApiResult.success(data: []);

  @override
  Future<ApiResult<ProductEntity>> upsert({
    required ProductUpsertReqEntity req,
  }) async {
    lastUpsert = req;
    return ApiResult.success(data: ProductEntity(id: req.id ?? 1));
  }

  @override
  Future<ApiResult<void>> delete(int id) async =>
      const ApiResult.success(data: null);
}

Future<void> _flush() => Future<void>.delayed(const Duration(milliseconds: 50));

void main() {
  test('تعديل الأوزان يصل للمستودع عند الحفظ', () async {
    final repo = _FakeProductsRepo();
    final bloc = ProductUpsertBloc(
      productsUseCases: ProductsUseCase(productsRepo: repo),
    );
    addTearDown(bloc.close);

    bloc.add(const ProductUpsertEvent.reset());
    await _flush();
    bloc.add(
      ProductUpsertEvent.dataChanged(
        productUpsertReq: ProductUpsertReqEntity(
          id: 1,
          name: GenericFormInput.dirty(value: 'بوري مشوي'),
          title: GenericFormInput.dirty(value: 'بوري مشوي على الفحم'),
          description: GenericFormInput.dirty(value: 'سمك على الفحم'),
          price: GenericFormInput.dirty(value: '130'),
          categoryId: const GenericFormInput.dirty(value: '1'),
          availableWeights: const [0.5, 1],
        ),
      ),
    );
    await _flush();
    bloc.add(const ProductUpsertEvent.upsert());
    await _flush();

    expect(repo.lastUpsert?.availableWeights, [0.5, 1]);
  });
}
