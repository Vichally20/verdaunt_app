import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/products/domain/product.dart';
import 'package:verdaunt_app/features/products/presentation/controller/products_controller.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Sheet to add stock per variant. Sold-out and low variants are prefilled.
Future<void> showRestockSheet(BuildContext context, Product product) {
  return AppBottomSheet.show<void>(
    context: context,
    title: 'Restock',
    builder: (_) => _RestockBody(product: product),
  );
}

class _RestockBody extends StatefulWidget {
  const _RestockBody({required this.product});

  final Product product;

  @override
  State<_RestockBody> createState() => _RestockBodyState();
}

class _RestockBodyState extends State<_RestockBody> {
  late final List<int> _add = [
    for (final v in widget.product.variants)
      switch (v.level) {
        StockLevel.out => 4,
        StockLevel.low => 2,
        StockLevel.ok => 0,
      },
  ];

  int get _total => _add.fold(0, (a, b) => a + b);

  void _save() {
    ProductsController.to.restock(widget.product.id, _add);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final variants = widget.product.variants;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Transform.translate(
          offset: const Offset(0, -AppSpacing.md),
          child: Text(
            '${widget.product.name} · add to each variant',
            style: AppTypography.bodyMd.copyWith(color: palette.outline),
          ),
        ),
        Flexible(
          child: AppCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              children: [
                for (var i = 0; i < variants.length; i++)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 12, 6),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                variants[i].values.isEmpty
                                    ? 'Stock'
                                    : variants[i].label,
                                style: AppTypography.bodyLg.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                switch (variants[i].level) {
                                  StockLevel.out => 'Sold out',
                                  _ => '${variants[i].stock} left',
                                },
                                style: AppTypography.bodySm.copyWith(
                                  color: switch (variants[i].level) {
                                    StockLevel.out => palette.expense,
                                    StockLevel.low =>
                                      palette.onTertiaryFixedVariant,
                                    StockLevel.ok => palette.outline,
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        QuantityStepper(
                          value: _add[i],
                          label: variants[i].label,
                          display: _add[i] == 0 ? '0' : '+${_add[i]}',
                          valueColor: _add[i] == 0 ? null : palette.income,
                          onChanged: (value) => setState(() => _add[i] = value),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          label: _total == 0 ? 'Nothing to add' : 'Add $_total to stock',
          expand: true,
          onPressed: _total == 0 ? null : _save,
        ),
      ],
    );
  }
}
