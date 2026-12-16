import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/categories/domain/entities/categories_res_entity.dart';
import 'package:alzefr_dash/features/categories/present/blocs/bloc/categories_bloc.dart';
import 'package:alzefr_dash/features/categories/present/view/widgets/categories_view.dart';
import 'package:alzefr_dash/features/products/domain/entities/product_entity.dart';
import 'package:alzefr_dash/features/products/present/view/widgets/list/products_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_use_cases.dart';
import 'dashboard_test_app.dart';

void main() {
  final products = List.generate(10, (i) {
    return ProductEntity(
      id: i + 1,
      name: 'منتج ${i + 1}',
      title: 'منتج ${i + 1}',
      price: '100',
      category: const CategoryEntity(id: 7, name: 'مشويات'),
    );
  });

  testWidgets('header and KPI cards fade away on scroll and return', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      ProductsContent(
        products: products,
        categories: const [CategoryEntity(id: 7, name: 'مشويات')],
        onAdd: () {},
      ),
      size: const Size(390, 700),
    );
    expect(find.byType(CustomScrollView), findsOneWidget);
    expect(find.text('قائمة المنتجات'), findsOneWidget);
    expect(find.text('إجمالي المنتجات'), findsOneWidget);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1200));
    await tester.pumpAndSettle();
    expect(find.text('قائمة المنتجات'), findsNothing);
    expect(find.text('إجمالي المنتجات'), findsNothing);
    expect(find.text('منتج 3'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, 1200));
    await tester.pumpAndSettle();
    expect(find.text('إجمالي المنتجات'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('categories header and KPI cards fade on scroll', (tester) async {
    final categories = List.generate(10, (i) {
      return CategoryEntity(id: i + 1, name: 'تصنيف ${i + 1}');
    });
    final bloc = CategoriesBloc(
      categoriesUseCases: FakeCategoriesUseCases()
        ..result.complete(ApiResult.success(data: categories)),
    );
    getIt.registerSingleton<CategoriesBloc>(bloc);
    addTearDown(() async {
      await bloc.close();
      await getIt.reset();
    });
    bloc.add(const CategoriesEvent.get());
    await pumpDashboard(
      tester,
      const CategoriesView(),
      size: const Size(390, 700),
    );
    expect(find.text('إجمالي التصنيفات'), findsOneWidget);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1200));
    await tester.pumpAndSettle();
    expect(find.text('إجمالي التصنيفات'), findsNothing);
    expect(find.text('تصنيف 10'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
