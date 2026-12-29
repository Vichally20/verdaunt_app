import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/product_routes.dart';
import 'package:verdaunt_app/core/shell/main_shell.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/products/domain/product.dart';
import 'package:verdaunt_app/features/products/presentation/controller/products_controller.dart';
import 'package:verdaunt_app/features/products/presentation/widgets/product_widgets.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Catalogue body under the Orders | Products switch.
class ProductsTab extends StatefulWidget {
  const ProductsTab({super.key});

  @override
  State<ProductsTab> createState() => _ProductsTabState();
}

class _ProductsTabState extends State<ProductsTab> {
  final controller = ProductsController.to;
  late final _search = TextEditingController(text: controller.query.value);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final products = controller.visible;
      final grid = controller.layout.value == ProductLayout.grid;
      return ListView(
        padding: const EdgeInsets.only(bottom: shellDockClearance),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.margin),
            child: AppTextField(
              hint: 'Search products',
              controller: _search,
              onChanged: (value) => controller.query.value = value,
              prefix: Padding(
                padding: const EdgeInsets.only(left: 18, right: 10),
                child: Icon(
                  Icons.search_rounded,
                  size: 20,
                  color: context.palette.outline,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: FilterPills<ProductFilter>(
                  padding: const EdgeInsets.only(
                    left: AppSpacing.margin,
                    right: AppSpacing.sm,
                  ),
                  options: ProductFilter.values,
                  selected: controller.filter.value,
                  onSelected: (value) => controller.filter.value = value,
                  labelOf: (filter) => switch (filter) {
                    ProductFilter.all => 'All',
                    ProductFilter.low => 'Low stock',
                    ProductFilter.out => 'Sold out',
                  },
                  countOf: controller.countFor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.margin),
                child: AppIconButton(
                  icon: grid
                      ? Icons.view_agenda_outlined
                      : Icons.grid_view_rounded,
                  tooltip: grid ? 'Show as list' : 'Show as grid',
                  size: 40,
                  onPressed: controller.toggleLayout,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.margin),
            child: products.isEmpty
                ? AppCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Text(
                      controller.products.isEmpty
                          ? 'No products yet'
                          : 'No products match',
                      style: AppTypography.bodyMd.copyWith(
                        color: context.palette.outline,
                      ),
                    ),
                  )
                : grid
                ? _ProductGrid(products: products)
                : AppCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        for (final product in products)
                          ListRow(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.margin,
                              vertical: 12,
                            ),
                            leading: ProductThumb(product: product),
                            title: product.name,
                            subtitle: product.metaLabel,
                            trailingWidget: StockChip(product: product),
                            onTap: () => _open(product),
                          ),
                      ],
                    ),
                  ),
          ),
        ],
      );
    });
  }
}

void _open(Product product) =>
    Get.toNamed(ProductRoutes.detail, arguments: product.id);

/// Two-column cards: square photo, name, price, stock.
class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.products});

  final List<Product> products;

  static const _gap = AppSpacing.gutterSm;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tile = (constraints.maxWidth - _gap) / 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: _gap,
            mainAxisSpacing: _gap,
            // Square photo plus three lines of text and the chip.
            mainAxisExtent: tile + 104,
          ),
          itemBuilder: (context, i) => _ProductTile(product: products[i]),
        );
      },
    );
  }
}

class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 24,
      padding: const EdgeInsets.all(8),
      onTap: () => _open(product),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: ProductThumb(product: product, size: null, radius: 18),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 10, 6, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyMd.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  product.priceLabel,
                  style: AppTypography.bodyMd.copyWith(
                    color: context.palette.outline,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                StockChip(product: product),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
