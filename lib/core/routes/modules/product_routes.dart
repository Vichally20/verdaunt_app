import 'package:get/get.dart';
import 'package:verdaunt_app/features/products/presentation/pages/product_added_page.dart';
import 'package:verdaunt_app/features/products/presentation/pages/product_detail_page.dart';
import 'package:verdaunt_app/features/products/presentation/pages/product_form_page.dart';
import 'package:verdaunt_app/features/products/presentation/pages/product_share_page.dart';
import 'package:verdaunt_app/features/products/presentation/pages/product_variants_page.dart';

/// The catalogue lives under Orders › Products; these are its pushed screens.
class ProductRoutes {
  /// Argument: product id.
  static const detail = '/products/detail';

  /// Argument: `ProductFormArgs`.
  static const form = '/products/form';

  /// Argument: `VariantsArgs`. Returns a `VariantsResult`.
  static const variants = '/products/variants';

  /// Argument: `ProductAddedArgs`.
  static const added = '/products/added';

  /// Argument: product id.
  static const share = '/products/share';

  static final pages = <GetPage>[
    GetPage(name: detail, page: () => const ProductDetailPage()),
    GetPage(name: form, page: () => const ProductFormPage()),
    GetPage(name: variants, page: () => const ProductVariantsPage()),
    GetPage(name: added, page: () => const ProductAddedPage()),
    GetPage(name: share, page: () => const ProductSharePage()),
  ];
}
