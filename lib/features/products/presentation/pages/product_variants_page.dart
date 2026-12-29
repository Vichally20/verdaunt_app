import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/products/domain/product.dart';
import 'package:verdaunt_app/features/products/presentation/product_args.dart';
import 'package:verdaunt_app/features/products/presentation/widgets/product_widgets.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Sizes, colours and stock per combination. Route argument:
/// [VariantsArgs]; pops with a [VariantsResult] on Done.
class ProductVariantsPage extends StatefulWidget {
  const ProductVariantsPage({super.key, this.args});

  final VariantsArgs? args;

  @override
  State<ProductVariantsPage> createState() => _ProductVariantsPageState();
}

class _ProductVariantsPageState extends State<ProductVariantsPage> {
  late final VariantsArgs _args =
      widget.args ??
      switch (Get.arguments) {
        final VariantsArgs args => args,
        _ => const VariantsArgs(options: [], variants: [], price: 0),
      };

  late List<ProductOption> _options = List.of(_args.options);
  late List<ProductVariant> _variants = _args.options.isEmpty
      ? const []
      : List.of(_args.variants);

  static const _suggestions = {
    'Size': ['XS', 'S', 'M', 'L', 'XL', 'XXL'],
    'Colour': ['Black', 'White', 'Brown', 'Beige', 'Red', 'Blue', 'Green'],
  };

  bool get _hasValues => _options.any((o) => o.values.isNotEmpty);

  int get _total => _variants.fold(0, (a, v) => a + v.stock);

  void _setOptions(List<ProductOption> options) {
    setState(() {
      _options = options;
      _variants = options.any((o) => o.values.isNotEmpty)
          ? combineVariants(options, previous: _variants)
          : const [];
    });
  }

  void _addOption(String name) {
    _setOptions([..._options, ProductOption(name: name, values: const [])]);
    _addValue(_options.length - 1);
  }

  void _removeOption(int index) {
    _setOptions(List.of(_options)..removeAt(index));
  }

  void _removeValue(int optionIndex, String value) {
    final option = _options[optionIndex];
    _setOptions([
      for (var i = 0; i < _options.length; i++)
        i == optionIndex
            ? option.copyWith(
                values: option.values.where((v) => v != value).toList(),
              )
            : _options[i],
    ]);
  }

  Future<void> _addValue(int optionIndex) async {
    final option = _options[optionIndex];
    final added = await _AddValueSheet.show(
      context,
      option: option,
      suggestions: (_suggestions[option.name] ?? const [])
          .where((s) => !option.values.contains(s))
          .toList(),
    );
    if (added == null || added.isEmpty || !mounted) return;
    final fresh = added.where((v) => !option.values.contains(v)).toList();
    if (fresh.isEmpty) return;
    _setOptions([
      for (var i = 0; i < _options.length; i++)
        i == optionIndex
            ? option.copyWith(values: [...option.values, ...fresh])
            : _options[i],
    ]);
  }

  void _done() {
    Get.back(
      result: VariantsResult(
        options: _options.where((o) => o.values.isNotEmpty).toList(),
        variants: _variants,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final missing = _suggestions.keys
        .where((name) => !_options.any((o) => o.name == name))
        .toList();

    return Scaffold(
      backgroundColor: palette.background,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenHeader(title: 'Variants'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.margin,
                  AppSpacing.md,
                  AppSpacing.margin,
                  AppSpacing.lg,
                ),
                children: [
                  if (_options.isNotEmpty)
                    AppCard(
                      radius: 24,
                      padding: const EdgeInsets.fromLTRB(20, 12, 12, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var i = 0; i < _options.length; i++) ...[
                            if (i > 0)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                child: Divider(
                                  height: 1,
                                  color: palette.surfaceContainer,
                                ),
                              ),
                            _OptionEditor(
                              option: _options[i],
                              onAdd: () => _addValue(i),
                              onRemoveValue: (value) => _removeValue(i, value),
                              onRemoveOption: () => _removeOption(i),
                            ),
                          ],
                        ],
                      ),
                    ),
                  if (missing.isNotEmpty) ...[
                    if (_options.isNotEmpty)
                      const SizedBox(height: AppSpacing.gutterSm),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final name in missing)
                          AppButton(
                            label: 'Add ${name.toLowerCase()}s',
                            icon: Icons.add_rounded,
                            small: true,
                            variant: AppButtonVariant.secondary,
                            onPressed: () => _addOption(name),
                          ),
                      ],
                    ),
                  ],
                  if (_hasValues) ...[
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      children: [
                        const Expanded(
                          child: Text('Stock', style: AppTypography.headlineSm),
                        ),
                        Text(
                          '$_total in stock',
                          style: AppTypography.bodyMd.copyWith(
                            color: palette.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppCard(
                      radius: 24,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Column(
                        children: [
                          for (var i = 0; i < _variants.length; i++)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(20, 6, 12, 6),
                              child: Row(
                                children: [
                                  for (final value in _variants[i].values)
                                    if (swatchFor(value) != null) ...[
                                      ColourDot(name: value, size: 12),
                                      const SizedBox(width: 10),
                                    ],
                                  Expanded(
                                    child: Text(
                                      _variants[i].label,
                                      style: AppTypography.bodyLg.copyWith(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  QuantityStepper(
                                    value: _variants[i].stock,
                                    label: _variants[i].label,
                                    valueColor: _variants[i].stock == 0
                                        ? palette.expense
                                        : null,
                                    onChanged: (value) => setState(() {
                                      _variants = List.of(_variants)
                                        ..[i] = _variants[i].copyWith(
                                          stock: value,
                                        );
                                    }),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (_args.price > 0) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Text(
                          'All variants sell at ${formatNaira(_args.price)}',
                          style: AppTypography.bodySm.copyWith(
                            color: palette.outline,
                          ),
                        ),
                      ),
                    ],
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
              child: AppButton(label: 'Done', expand: true, onPressed: _done),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionEditor extends StatelessWidget {
  const _OptionEditor({
    required this.option,
    required this.onAdd,
    required this.onRemoveValue,
    required this.onRemoveOption,
  });

  final ProductOption option;
  final VoidCallback onAdd;
  final ValueChanged<String> onRemoveValue;
  final VoidCallback onRemoveOption;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Eyebrow(option.name)),
            IconButton(
              tooltip: 'Remove ${option.name.toLowerCase()}',
              visualDensity: VisualDensity.compact,
              onPressed: onRemoveOption,
              icon: Icon(
                Icons.delete_outline_rounded,
                size: 18,
                color: palette.outline,
              ),
            ),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final value in option.values)
              _ValueChip(
                value: value,
                colour: option.isColour,
                onRemove: () => onRemoveValue(value),
              ),
            Semantics(
              button: true,
              label: 'Add ${option.name.toLowerCase()}',
              excludeSemantics: true,
              child: DashedBorder(
                color: palette.outlineVariant,
                radius: 18,
                child: InkWell(
                  onTap: onAdd,
                  borderRadius: AppRadius.borderFull,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    child: Text(
                      '+ Add',
                      style: AppTypography.labelLg.copyWith(
                        color: palette.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ValueChip extends StatelessWidget {
  const _ValueChip({
    required this.value,
    required this.colour,
    required this.onRemove,
  });

  final String value;
  final bool colour;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Semantics(
      button: true,
      label: 'Remove $value',
      excludeSemantics: true,
      child: Material(
        color: palette.graphite,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onRemove,
          child: Padding(
            padding: EdgeInsets.fromLTRB(colour ? 10 : 14, 8, 10, 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (colour && swatchFor(value) != null) ...[
                  ColourDot(name: value),
                  const SizedBox(width: 8),
                ],
                Text(
                  value,
                  style: AppTypography.labelLg.copyWith(
                    color: palette.onPrimary,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.close_rounded,
                  size: 14,
                  color: palette.onPrimaryContainer,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Type a value or tap suggestions; returns everything picked.
class _AddValueSheet extends StatefulWidget {
  const _AddValueSheet({required this.option, required this.suggestions});

  final ProductOption option;
  final List<String> suggestions;

  static Future<List<String>?> show(
    BuildContext context, {
    required ProductOption option,
    required List<String> suggestions,
  }) {
    return AppBottomSheet.show<List<String>>(
      context: context,
      title: 'Add ${option.name.toLowerCase()}',
      builder: (_) => _AddValueSheet(option: option, suggestions: suggestions),
    );
  }

  @override
  State<_AddValueSheet> createState() => _AddValueSheetState();
}

class _AddValueSheetState extends State<_AddValueSheet> {
  final _text = TextEditingController();
  final _picked = <String>[];

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _finish() {
    final typed = _text.text
        .split(',')
        .map((v) => v.trim())
        .where((v) => v.isNotEmpty);
    Navigator.of(context).pop([..._picked, ...typed]);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final count = _picked.length + (_text.text.trim().isEmpty ? 0 : 1);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.suggestions.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final s in widget.suggestions)
                FilterChip(
                  label: Text(s),
                  selected: _picked.contains(s),
                  showCheckmark: false,
                  avatar: widget.option.isColour && swatchFor(s) != null
                      ? ColourDot(name: s)
                      : null,
                  selectedColor: palette.graphite,
                  backgroundColor: palette.surfaceContainerLowest,
                  side: BorderSide.none,
                  shape: const StadiumBorder(),
                  labelStyle: AppTypography.labelLg.copyWith(
                    color: _picked.contains(s)
                        ? palette.onPrimary
                        : palette.onSurface,
                  ),
                  onSelected: (on) =>
                      setState(() => on ? _picked.add(s) : _picked.remove(s)),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        AppTextField(
          label: 'Or type your own',
          hint: widget.option.isColour ? 'e.g. Olive' : 'e.g. 42',
          controller: _text,
          textCapitalization: TextCapitalization.words,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          label: count == 0 ? 'Add' : 'Add $count',
          expand: true,
          onPressed: count == 0 ? null : _finish,
        ),
      ],
    );
  }
}
