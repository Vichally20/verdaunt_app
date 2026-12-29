import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/product_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/products/domain/product.dart';
import 'package:verdaunt_app/features/products/presentation/controller/products_controller.dart';
import 'package:verdaunt_app/features/products/presentation/product_args.dart';
import 'package:verdaunt_app/features/products/presentation/widgets/product_widgets.dart';
import 'package:verdaunt_app/features/products/presentation/widgets/restock_sheet.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Route argument: the product id.
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, this.productId});

  final String? productId;

  @override
  Widget build(BuildContext context) {
    final controller = ProductsController.to;
    final id = productId ?? Get.arguments as String?;

    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Obx(() {
          final product = id == null ? null : controller.find(id);
          if (product == null) {
            return const Column(
              children: [
                ScreenHeader(),
                Expanded(child: Center(child: Text('Product not found'))),
              ],
            );
          }
          return Column(
            children: [
              ScreenHeader(
                trailing: AppIconButton(
                  icon: Icons.edit_outlined,
                  tooltip: 'Edit product',
                  onPressed: () => Get.toNamed(
                    ProductRoutes.form,
                    arguments: ProductFormArgs(productId: product.id),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.margin,
                    AppSpacing.sm,
                    AppSpacing.margin,
                    AppSpacing.lg,
                  ),
                  children: [
                    _Gallery(product: product),
                    const SizedBox(height: AppSpacing.margin),
                    Text(product.name, style: AppTypography.headlineLgMobile),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product.priceLabel,
                            style: AppTypography.displayLg.copyWith(
                              fontSize: 32,
                              height: 40 / 32,
                              letterSpacing: -0.8,
                            ),
                          ),
                        ),
                        StockChip(product: product),
                      ],
                    ),
                    if (product.hasVariants) ...[
                      const SizedBox(height: AppSpacing.margin),
                      _StockCard(product: product),
                    ],
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.margin,
                  AppSpacing.sm,
                  AppSpacing.margin,
                  AppSpacing.md,
                ),
                child: DocumentActionBar(
                  secondary: AppButton(
                    label: 'Restock',
                    icon: Icons.add_rounded,
                    variant: AppButtonVariant.secondary,
                    expand: true,
                    onPressed: () => showRestockSheet(context, product),
                  ),
                  primary: AppButton(
                    label: 'Share product',
                    icon: Icons.ios_share_rounded,
                    expand: true,
                    onPressed: () =>
                        Get.toNamed(ProductRoutes.share, arguments: product.id),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _Gallery extends StatefulWidget {
  const _Gallery({required this.product});

  final Product product;

  @override
  State<_Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<_Gallery> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final photos = widget.product.photos;
    final palette = context.palette;

    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: SizedBox(
        height: 240,
        child: photos.isEmpty
            ? ProductPlaceholder(product: widget.product, iconSize: 72)
            : Stack(
                children: [
                  PageView(
                    onPageChanged: (page) => setState(() => _page = page),
                    children: [
                      for (final path in photos)
                        Image.file(
                          File(path),
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) =>
                              ProductPlaceholder(product: widget.product),
                        ),
                    ],
                  ),
                  if (photos.length > 1)
                    Positioned(
                      bottom: 14,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var i = 0; i < photos.length; i++)
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: i == _page ? 18 : 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: i == _page
                                    ? palette.graphite
                                    : palette.graphite.withValues(alpha: 0.25),
                                borderRadius: AppRadius.borderFull,
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}

class _StockCard extends StatelessWidget {
  const _StockCard({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final notes = [
      if (product.soldOutVariants > 0) '${product.soldOutVariants} sold out',
      if (product.lowVariants > 0) '${product.lowVariants} running low',
    ];

    return AppCard(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('Stock', style: AppTypography.headlineSm),
              ),
              Text(
                product.options.map((o) => o.name).join(' · '),
                style: AppTypography.bodySm.copyWith(
                  color: context.palette.outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          VariantStockGrid(product: product),
          if (notes.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(
              notes.join(' · '),
              style: AppTypography.bodySm.copyWith(
                color: context.palette.outline,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
