import 'package:verdaunt_app/features/products/domain/product.dart';

/// Opens the product form. No [productId] means a new product.
class ProductFormArgs {
  const ProductFormArgs({this.productId, this.fromOnboarding = false});

  final String? productId;

  /// Saving from the launch checklist ticks its "First product" step.
  final bool fromOnboarding;
}

class VariantsArgs {
  const VariantsArgs({
    required this.options,
    required this.variants,
    required this.price,
  });

  final List<ProductOption> options;
  final List<ProductVariant> variants;
  final int price;
}

class VariantsResult {
  const VariantsResult({required this.options, required this.variants});

  final List<ProductOption> options;
  final List<ProductVariant> variants;
}

class ProductAddedArgs {
  const ProductAddedArgs({
    required this.productId,
    this.fromOnboarding = false,
  });

  final String productId;
  final bool fromOnboarding;
}
