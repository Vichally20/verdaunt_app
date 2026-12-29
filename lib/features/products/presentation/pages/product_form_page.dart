import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:verdaunt_app/core/routes/modules/product_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/onboarding/onboarding_demo.dart';
import 'package:verdaunt_app/features/products/domain/product.dart';
import 'package:verdaunt_app/features/products/presentation/controller/products_controller.dart';
import 'package:verdaunt_app/features/products/presentation/product_args.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// New product, or edit an existing one. Route argument: [ProductFormArgs].
class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key, this.args});

  final ProductFormArgs? args;

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _controller = ProductsController.to;
  late final ProductFormArgs _args =
      widget.args ??
      switch (Get.arguments) {
        final ProductFormArgs args => args,
        _ => const ProductFormArgs(),
      };
  late final Product? _editing = _args.productId == null
      ? null
      : _controller.find(_args.productId!);

  late final _name = TextEditingController(text: _editing?.name ?? '');
  late final _price = TextEditingController(
    text: _editing == null ? '' : _thousands(_editing.price),
  );
  late List<String> _photos = List.of(_editing?.photos ?? const []);
  late bool _hasVariants = _editing?.hasVariants ?? false;
  late List<ProductOption> _options = List.of(_editing?.options ?? const []);
  late List<ProductVariant> _variants = List.of(
    _editing?.variants ?? const [ProductVariant(values: [], stock: 1)],
  );
  late int _simpleStock = _editing == null || _editing.hasVariants
      ? 1
      : _editing.stock;

  int get _priceValue =>
      int.tryParse(_price.text.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  bool get _canSave =>
      _name.text.trim().isNotEmpty &&
      _priceValue > 0 &&
      (!_hasVariants || _options.any((o) => o.values.isNotEmpty));

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _addPhoto() async {
    final source = await AppBottomSheet.show<ImageSource>(
      context: context,
      title: 'Add photo',
      builder: (sheetContext) => AppCard(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListRow(
              leading: const IconPebble(icon: Icons.photo_camera_outlined),
              title: 'Take photo',
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
            ),
            ListRow(
              leading: const IconPebble(icon: Icons.photo_library_outlined),
              title: 'Choose from library',
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;

    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1600,
        imageQuality: 85,
      );
      if (file == null || !mounted) return;
      setState(() => _photos = [..._photos, file.path]);
    } on PlatformException {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Couldn't open photos. Check permissions."),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _editVariants() async {
    final result = await Get.toNamed(
      ProductRoutes.variants,
      arguments: VariantsArgs(
        options: _options,
        variants: _variants,
        price: _priceValue,
      ),
    );
    if (result is VariantsResult) {
      setState(() {
        _options = result.options;
        _variants = result.variants;
      });
    }
  }

  void _toggleVariants(bool on) {
    setState(() => _hasVariants = on);
    if (on && _options.isEmpty) _editVariants();
  }

  void _save() {
    final options = _hasVariants
        ? _options.where((o) => o.values.isNotEmpty).toList()
        : const <ProductOption>[];
    final variants = _hasVariants
        ? combineVariants(options, previous: _variants)
        : [ProductVariant(values: const [], stock: _simpleStock)];

    final product = Product(
      id: _editing?.id ?? _controller.newId(),
      name: _name.text.trim(),
      price: _priceValue,
      kind:
          _editing?.kind ??
          (_hasVariants ? ProductKind.apparel : ProductKind.goods),
      options: options,
      variants: variants,
      photos: _photos,
    );
    _controller.save(product);

    if (_editing != null) {
      Get.back();
      return;
    }
    if (_args.fromOnboarding) OnboardingProgress.product = true;
    Get.offNamed(
      ProductRoutes.added,
      arguments: ProductAddedArgs(
        productId: product.id,
        fromOnboarding: _args.fromOnboarding,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final variantCount = combineVariants(_options).length;
    final variantStock = _variants.fold(0, (a, v) => a + v.stock);

    return Scaffold(
      backgroundColor: palette.background,
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: _editing == null ? 'New product' : 'Edit product',
              backIcon: Icons.close_rounded,
              backTooltip: 'Close',
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.margin,
                  AppSpacing.md,
                  AppSpacing.margin,
                  AppSpacing.lg,
                ),
                children: [
                  SizedBox(
                    height: 96,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _AddPhotoTile(onTap: _addPhoto),
                        for (var i = 0; i < _photos.length; i++) ...[
                          const SizedBox(width: 10),
                          _PhotoTile(
                            path: _photos[i],
                            index: i,
                            onRemove: () => setState(
                              () => _photos = List.of(_photos)..removeAt(i),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.margin),
                  AppTextField(
                    label: 'Name',
                    hint: 'e.g. Corduroy Jacket',
                    controller: _name,
                    textCapitalization: TextCapitalization.words,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: 'Price',
                    hint: '0',
                    controller: _price,
                    keyboardType: TextInputType.number,
                    inputFormatters: [_ThousandsFormatter()],
                    onChanged: (_) => setState(() {}),
                    prefix: Padding(
                      padding: const EdgeInsets.only(left: 20, right: 6),
                      child: Text(
                        '₦',
                        style: AppTypography.headlineSm.copyWith(
                          fontWeight: FontWeight.w400,
                          color: palette.outline,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.margin),
                  AppCard(
                    radius: 24,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        ListRow(
                          title: 'Has variants',
                          subtitle: 'Sizes, colours',
                          trailingWidget: AppSwitch(
                            value: _hasVariants,
                            onChanged: _toggleVariants,
                          ),
                        ),
                        Divider(height: 1, color: palette.surfaceContainer),
                        if (_hasVariants)
                          ListRow(
                            title: _options.isEmpty
                                ? 'Add sizes or colours'
                                : '$variantCount variants',
                            subtitle: _options.isEmpty
                                ? null
                                : '${_options.map((o) => o.values.join(' · ')).join(' — ')} · $variantStock in stock',
                            onTap: _editVariants,
                            trailingWidget: Icon(
                              Icons.chevron_right_rounded,
                              color: palette.outline,
                            ),
                          )
                        else
                          ListRow(
                            title: 'Stock',
                            trailingWidget: QuantityStepper(
                              value: _simpleStock,
                              label: 'stock',
                              onChanged: (value) =>
                                  setState(() => _simpleStock = value),
                            ),
                          ),
                      ],
                    ),
                  ),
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
              child: AppButton(
                label: _editing == null ? 'Save product' : 'Save changes',
                expand: true,
                onPressed: _canSave ? _save : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddPhotoTile extends StatelessWidget {
  const _AddPhotoTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Semantics(
      button: true,
      label: 'Add photo',
      excludeSemantics: true,
      child: DashedBorder(
        color: palette.outlineVariant,
        child: Material(
          color: palette.surfaceContainerLowest.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(22),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox.square(
              dimension: 96,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo_outlined,
                    size: 22,
                    color: palette.onSurfaceVariant,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Add photo',
                    style: AppTypography.labelMd.copyWith(
                      color: palette.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    required this.path,
    required this.index,
    required this.onRemove,
  });

  final String path;
  final int index;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 96,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.file(
              File(path),
              fit: BoxFit.cover,
              semanticLabel: 'Photo ${index + 1}',
              errorBuilder: (_, _, _) =>
                  ColoredBox(color: context.palette.surfaceContainer),
            ),
          ),
          Positioned(
            top: 6,
            right: 6,
            child: AppIconButton(
              icon: Icons.close_rounded,
              tooltip: 'Remove photo ${index + 1}',
              size: 28,
              onPressed: onRemove,
            ),
          ),
        ],
      ),
    );
  }
}

String _thousands(int value) {
  final digits = value.toString();
  final out = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) out.write(',');
    out.write(digits[i]);
  }
  return out.toString();
}

/// Keeps digits only and groups them in thousands as you type.
class _ThousandsFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return const TextEditingValue();
    final trimmed = digits.length > 9 ? digits.substring(0, 9) : digits;
    final text = _thousands(int.parse(trimmed));
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
