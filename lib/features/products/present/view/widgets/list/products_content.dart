import 'package:material_ui/material_ui.dart';

import '../../../../../categories/domain/entities/categories_res_entity.dart';
import '../../../../domain/entities/product_entity.dart';
import '../../products_widget.dart';
import 'products_category_filter.dart';
import 'products_header.dart';
import 'products_kpi_strip.dart';
import 'products_search_field.dart';

import 'package:alzefr_dash/core/widgets/feedback/empty_widget.dart';

class ProductsContent extends StatefulWidget {
  const ProductsContent({
    super.key,
    required this.products,
    required this.categories,
    required this.onAdd,
  });

  final List<ProductEntity> products;
  final List<CategoryEntity> categories;
  final VoidCallback onAdd;

  @override
  State<ProductsContent> createState() {
    return _ProductsContentState();
  }
}

class _ProductsContentState extends State<ProductsContent> {
  String _query = '';
  int? _categoryId;

  List<ProductEntity> get _filtered {
    final categories = {for (final c in widget.categories) c.id: c};
    final products = widget.products.map((product) {
      return product.copyWith(
        category: categories[product.category.id] ?? product.category,
      );
    }).toList();
    final categoryId = _categoryId;
    final scoped = categoryId == null
        ? products
        : products
              .where((product) => product.category.id == categoryId)
              .toList();
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) {
      return scoped;
    }
    return scoped.where((product) {
      return [
        product.title,
        product.name,
        product.description,
        product.category.name,
      ].any((field) {
        return field.toLowerCase().contains(query);
      });
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    final hasProducts = widget.products.isNotEmpty;
    // كل الكتل العلوية (العنوان وبطاقات الإحصائيات والبحث والفلتر) داخل
    // نفس التمرير كـ slivers، فتتلاشى بعيداً مع التمرير وتأخذ القائمة
    // المساحة الكاملة بدلاً من حجزها ثابتة أعلى الشاشة.
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: ProductsHeader(
                count: widget.products.length,
                onAdd: widget.onAdd,
              ),
            ),
            if (hasProducts)
              SliverToBoxAdapter(
                child: ProductsKpiStrip(
                  products: widget.products,
                  categoryCount: widget.categories.length,
                ),
              ),
            if (hasProducts)
              SliverToBoxAdapter(
                child: ProductsSearchField(
                  onChanged: (value) {
                    setState(() {
                      _query = value;
                    });
                  },
                ),
              ),
            if (hasProducts)
              SliverToBoxAdapter(
                child: ProductsCategoryFilter(
                  products: widget.products,
                  categories: widget.categories,
                  selectedId: _categoryId,
                  onSelected: (id) {
                    setState(() {
                      _categoryId = id;
                    });
                  },
                ),
              ),
            if (!hasProducts)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyWidget(
                  icon: Icons.restaurant_menu_outlined,
                  text: 'لا توجد منتجات بعد',
                  hint: 'أضف أول منتج ليظهر في المنيو الخاص بمطعمك',
                  actionText: 'إضافة منتج',
                  onAction: widget.onAdd,
                ),
              )
            else if (filtered.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyWidget(
                  icon: Icons.search_off_rounded,
                  text: 'لا توجد نتائج لبحثك',
                  hint: 'جرّب كلمة بحث أخرى أو امسح البحث لعرض كل المنتجات',
                ),
              )
            else
              ProductsWidget(products: filtered, asSliver: true),
          ],
        ),
      ),
    );
  }
}
