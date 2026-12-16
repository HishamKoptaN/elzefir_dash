import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../domain/entities/product_entity.dart';
import '../../../home/present/widgets/products/product_card.dart';

class ProductsWidget extends StatelessWidget {
  const ProductsWidget({
    super.key,
    required this.products,
    this.shrinkWrap = false,
  });
  final List<ProductEntity> products;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 800
            ? 3
            : width >= 520
            ? 2
            : 1;
        return GridView.builder(
          shrinkWrap: shrinkWrap,
          physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
          padding: .fromLTRB(16, 4.h, 16, 24.h),
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            // Slightly taller than wide so the description and price fit without
            // overflowing.
            childAspectRatio: 0.78,
            mainAxisSpacing: 16.h,
            crossAxisSpacing: 16,
          ),
          itemBuilder: (_, i) {
            return ProductCard(product: products[i]);
          },
        );
      },
    );
  }
}
