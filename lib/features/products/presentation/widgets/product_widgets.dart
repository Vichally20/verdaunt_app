import 'dart:io';

import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/products/domain/product.dart';
import 'package:verdaunt_app/features/products/presentation/controller/products_controller.dart';
import 'package:verdaunt_app/shared/shared.dart';

ChipTone stockTone(StockLevel level) => switch (level) {
  StockLevel.ok => ChipTone.neutral,
  StockLevel.low => ChipTone.warning,
  StockLevel.out => ChipTone.negative,
};

class StockChip extends StatelessWidget {
  const StockChip({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return StatusChip(
      label: product.stockLabel,
      tone: stockTone(product.level),
    );
  }
}

const _swatches = <String, Color>{
  'black': Color(0xFF1B1C1A),
  'white': Color(0xFFF2F1EE),
  'brown': Color(0xFF7A5A3C),
  'beige': Color(0xFFD4CEBE),
  'cream': Color(0xFFEDE6D6),
  'grey': Color(0xFF8A8B8F),
  'gray': Color(0xFF8A8B8F),
  'red': Color(0xFFB3261E),
  'pink': Color(0xFFE8A0B4),
  'blue': Color(0xFF2B5DA8),
  'navy': Color(0xFF1F2E4D),
  'green': Color(0xFF2E7D52),
  'yellow': Color(0xFFE5B83B),
  'gold': Color(0xFFC9A54A),
  'orange': Color(0xFFD9772B),
  'purple': Color(0xFF6B4BA1),
};

/// Swatch colour for a colour name, or null for names it doesn't know.
Color? swatchFor(String colourName) => _swatches[colourName.toLowerCase()];

class ColourDot extends StatelessWidget {
  const ColourDot({super.key, required this.name, this.size = 14});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colour = swatchFor(name);
    if (colour == null) return const SizedBox.shrink();
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colour,
        shape: BoxShape.circle,
        border: Border.all(color: context.palette.outlineVariant, width: 0.5),
      ),
    );
  }
}

/// Cover photo, or a tinted tile with a line icon when there is none.
class ProductThumb extends StatelessWidget {
  const ProductThumb({
    super.key,
    required this.product,
    this.size = 52,
    this.radius = 16,
    this.iconSize,
  });

  final Product product;
  final double? size;
  final double radius;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    final photo = product.photos.isEmpty ? null : product.photos.first;

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: size,
        height: size,
        child: photo == null
            ? ProductPlaceholder(product: product, iconSize: iconSize)
            : Image.file(
                File(photo),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    ProductPlaceholder(product: product, iconSize: iconSize),
              ),
      ),
    );
  }
}

class ProductPlaceholder extends StatelessWidget {
  const ProductPlaceholder({super.key, required this.product, this.iconSize});

  final Product product;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    final light = [
      AppColors.champagne,
      AppColors.surfaceContainer,
      AppColors.tertiaryFixed,
    ];
    final dark = [
      context.palette.surfaceContainerHigh,
      context.palette.surfaceContainer,
      context.palette.surfaceContainerHigh,
    ];
    final tints = context.isDarkMode ? dark : light;
    final tint = tints[product.id.hashCode.abs() % tints.length];

    return LayoutBuilder(
      builder: (context, constraints) => ColoredBox(
        color: tint,
        child: Center(
          child: Icon(
            product.kind == ProductKind.apparel
                ? Icons.checkroom_outlined
                : Icons.inventory_2_outlined,
            size: iconSize ?? constraints.biggest.shortestSide * 0.42,
            color: context.isDarkMode
                ? context.palette.outline
                : AppColors.outline,
          ),
        ),
      ),
    );
  }
}

/// Stock per variant: rows by the first option, cells by the second.
class VariantStockGrid extends StatelessWidget {
  const VariantStockGrid({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final options = product.options.where((o) => o.values.isNotEmpty).toList();
    if (options.length != 2) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final v in product.variants)
            _Cell(label: v.label, stock: v.stock, width: 72),
        ],
      );
    }

    final rows = options[0];
    final columns = options[1].values.length;
    return Column(
      children: [
        for (var r = 0; r < rows.values.length; r++) ...[
          if (r > 0) const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              SizedBox(
                width: 84,
                child: Row(
                  children: [
                    if (rows.isColour) ...[
                      ColourDot(name: rows.values[r]),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                    Flexible(
                      child: Text(
                        rows.values[r],
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodyMd.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              for (var c = 0; c < columns; c++) ...[
                if (c > 0) const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _Cell(
                    label: product.variants[r * columns + c].values[1],
                    stock: product.variants[r * columns + c].stock,
                  ),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({required this.label, required this.stock, this.width});

  final String label;
  final int stock;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final (fill, ink) = switch (stockLevelOf(stock)) {
      StockLevel.out => (palette.expenseFill, palette.expense),
      StockLevel.low => (palette.tertiaryFixed, palette.onTertiaryFixedVariant),
      StockLevel.ok => (AppColors.surfaceContainerLow, palette.onSurface),
    };
    final dark = context.isDarkMode;

    return Semantics(
      label: '$label, ${stock == 0 ? 'sold out' : '$stock left'}',
      excludeSemantics: true,
      child: Container(
        width: width,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: dark && stockLevelOf(stock) == StockLevel.ok
              ? palette.surfaceContainer
              : fill,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text.rich(
          TextSpan(
            text: '$label  ',
            style: AppTypography.bodyMd.copyWith(
              color: stockLevelOf(stock) == StockLevel.ok
                  ? palette.outline
                  : ink,
            ),
            children: [
              TextSpan(
                text: '$stock',
                style: AppTypography.bodyMd.copyWith(
                  fontWeight: FontWeight.w600,
                  color: ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bottom sheet to pick a product, e.g. to attach in chat.
Future<Product?> showProductPicker(BuildContext context) {
  final products = ProductsController.to.products;
  return AppBottomSheet.show<Product>(
    context: context,
    title: 'Attach product',
    builder: (sheetContext) => ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.55,
      ),
      child: AppCard(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: ListView(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          children: [
            for (final product in products)
              ListRow(
                leading: ProductThumb(product: product, size: 44, radius: 14),
                title: product.name,
                subtitle: product.metaLabel,
                trailingWidget: StockChip(product: product),
                onTap: () => Navigator.of(sheetContext).pop(product),
              ),
          ],
        ),
      ),
    ),
  );
}
