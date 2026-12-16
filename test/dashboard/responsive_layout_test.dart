import 'package:alzefr_dash/core/widgets/bg_container_widget.dart';
import 'package:alzefr_dash/features/auth/widgets/auth_page_layout.dart';
import 'package:alzefr_dash/features/categories/domain/entities/categories_res_entity.dart';
import 'package:alzefr_dash/features/categories/present/view/widgets/categories_kpi_strip.dart';
import 'package:alzefr_dash/features/products/domain/entities/product_entity.dart';
import 'package:alzefr_dash/features/products/present/view/products_widget.dart';
import 'package:alzefr_dash/features/products/present/view/widgets/list/products_kpi_strip.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'dashboard_test_app.dart';

void main() {
  const longArabic =
      'اسم منتج طويل جداً مع وصف عربي طويل ومسافات ونصوص تزيد الضغط على التخطيط والعرض';
  const product = ProductEntity(
    id: 1,
    name: longArabic,
    title: longArabic,
    description: longArabic,
    price: '1250.50',
    category: CategoryEntity(id: 1, name: longArabic),
  );

  for (final width in [390.0, 768.0, 1280.0, 1440.0]) {
    testWidgets(
      'responsive dashboard content does not overflow at $width RTL',
      (tester) async {
        await pumpDashboard(
          tester,
          SingleChildScrollView(
            child: Column(
              children: [
                const AuthPageLayout(title: longArabic, form: SizedBox()),
                BgContainerWidget(child: Text(longArabic)),
                const ProductsKpiStrip(products: [product], categoryCount: 1),
                const CategoriesKpiStrip(
                  categories: [
                    CategoryEntity(id: 1, name: longArabic, image: 'x'),
                    CategoryEntity(id: 2, name: longArabic),
                  ],
                ),
                SizedBox(
                  height: 600,
                  child: const ProductsWidget(products: [product]),
                ),
              ],
            ),
          ),
          size: Size(width, 1000),
          textScale: 1.2,
        );

        expect(tester.takeException(), isNull);
      },
    );
  }
}
