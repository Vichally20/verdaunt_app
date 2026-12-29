import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/product_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/products/presentation/controller/products_controller.dart';
import 'package:verdaunt_app/features/products/presentation/product_args.dart';
import 'package:verdaunt_app/features/products/presentation/widgets/product_widgets.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Shown after saving a new product. Route argument: [ProductAddedArgs].
class ProductAddedPage extends StatelessWidget {
  const ProductAddedPage({super.key, this.args});

  final ProductAddedArgs? args;

  @override
  Widget build(BuildContext context) {
    final resolved = args ?? Get.arguments as ProductAddedArgs;
    final product = ProductsController.to.find(resolved.productId);
    final palette = context.palette;

    return Scaffold(
      backgroundColor: palette.background,
      body: BrandBackdrop(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.margin),
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: palette.surfaceContainerLowest,
                          shape: BoxShape.circle,
                          boxShadow: AppShadows.floating,
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          size: 34,
                          color: palette.income,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Product added',
                        textAlign: TextAlign.center,
                        style: AppTypography.displayLg.copyWith(fontSize: 36),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Ready to sell in chat.',
                        textAlign: TextAlign.center,
                        style: AppTypography.bodyLg.copyWith(
                          color: palette.outline,
                        ),
                      ),
                      if (product != null) ...[
                        const SizedBox(height: AppSpacing.lg),
                        AppCard(
                          radius: 24,
                          padding: const EdgeInsets.all(14),
                          onTap: () => Get.toNamed(
                            ProductRoutes.detail,
                            arguments: product.id,
                          ),
                          child: Row(
                            children: [
                              ProductThumb(
                                product: product,
                                size: 64,
                                radius: 18,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: AppTypography.bodyLg.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      '${product.metaLabel} · ${product.stockLabel}',
                                      style: AppTypography.bodyMd.copyWith(
                                        color: palette.outline,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.chevron_right_rounded,
                                color: palette.outline,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (product != null)
                  AppButton(
                    label: 'Share it',
                    icon: Icons.ios_share_rounded,
                    expand: true,
                    onPressed: () =>
                        Get.toNamed(ProductRoutes.share, arguments: product.id),
                  ),
                const SizedBox(height: AppSpacing.gutterSm),
                AppButton(
                  label: 'Add another',
                  variant: AppButtonVariant.secondary,
                  expand: true,
                  onPressed: () => Get.offNamed(
                    ProductRoutes.form,
                    arguments: ProductFormArgs(
                      fromOnboarding: resolved.fromOnboarding,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                AppTextLink(label: 'Done', onTap: Get.back),
                const SizedBox(height: AppSpacing.sm),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
