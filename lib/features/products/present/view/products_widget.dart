import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../domain/entities/product_entity.dart';
import '../../../home/present/widgets/products/product_card.dart';

class ProductsWidget extends StatelessWidget {
  const ProductsWidget({
    super.key,
    required this.products,
    this.shrinkWrap = false,
    this.asSliver = false,
  });
  final List<ProductEntity> products;
  final bool shrinkWrap;

  /// عند التفعيل تُبنى الشبكة كـ sliver داخل `CustomScrollView` بحيث
  /// تتحرك مع بقية المحتوى بعيداً عند التمرير بدلاً من حجز مساحة ثابتة.
  final bool asSliver;

  SliverGridDelegate _delegateFor(double width) {
    final columns = width >= 800
        ? 3
        : width >= 520
        ? 2
        : 1;
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: columns,
      // Slightly taller than wide so the description and price fit without
      // overflowing.
      childAspectRatio: 0.78,
      mainAxisSpacing: 16.h,
      crossAxisSpacing: 16,
    );
  }

  Widget _cardAt(int i) {
    return ProductCard(product: products[i]);
  }

  @override
  Widget build(BuildContext context) {
    if (asSliver) {
      return SliverLayoutBuilder(
        builder: (context, constraints) {
          return SliverPadding(
            padding: .fromLTRB(16, 4.h, 16, 24.h),
            sliver: SliverGrid.builder(
              gridDelegate: _delegateFor(constraints.crossAxisExtent),
              itemCount: products.length,
              itemBuilder: (_, i) {
                return _cardAt(i);
              },
            ),
          );
        },
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        return GridView.builder(
          shrinkWrap: shrinkWrap,
          physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
          padding: .fromLTRB(16, 4.h, 16, 24.h),
          itemCount: products.length,
          gridDelegate: _delegateFor(constraints.maxWidth),
          itemBuilder: (_, i) {
            return _cardAt(i);
          },
        );
      },
    );
  }
}
