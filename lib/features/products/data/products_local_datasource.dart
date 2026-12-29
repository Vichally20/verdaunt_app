import 'package:verdaunt_app/features/products/domain/product.dart';

/// Demo catalogue until products are stored on the backend.
class ProductsLocalDatasource {
  const ProductsLocalDatasource();

  static const businessName = "Joy's Apparel";

  /// Placeholder until product links come from the storefront API.
  static String linkFor(Product product) =>
      'https://shop.example.com/joys-apparel/${product.id}';

  static const _sml = ProductOption(name: 'Size', values: ['S', 'M', 'L']);

  List<Product> load() {
    return [
      Product(
        id: 'corduroy-jacket',
        name: 'Corduroy Jacket',
        price: 35000,
        options: const [
          ProductOption(name: 'Colour', values: ['Black', 'Brown']),
          _sml,
        ],
        variants: _stock(
          const [
            ProductOption(name: 'Colour', values: ['Black', 'Brown']),
            _sml,
          ],
          const [3, 5, 0, 2, 6, 2],
        ),
      ),
      const Product(
        id: 'blender',
        name: '2-in-1 Blender',
        price: 45000,
        kind: ProductKind.goods,
        variants: [ProductVariant(values: [], stock: 2)],
      ),
      Product(
        id: 'silk-maxi-dress',
        name: 'Silk Maxi Dress',
        price: 31500,
        options: const [_sml],
        variants: _stock(const [_sml], const [0, 1, 0]),
      ),
      Product(
        id: 'ankara-two-piece',
        name: 'Ankara two-piece',
        price: 22000,
        options: const [
          ProductOption(name: 'Size', values: ['S', 'M', 'L', 'XL']),
        ],
        variants: _stock(
          const [
            ProductOption(name: 'Size', values: ['S', 'M', 'L', 'XL']),
          ],
          const [0, 0, 0, 0],
        ),
      ),
      const Product(
        id: 'steel-kettle',
        name: 'Steel Kettle',
        price: 22000,
        kind: ProductKind.goods,
        variants: [ProductVariant(values: [], stock: 14)],
      ),
      Product(
        id: 'silk-blouse',
        name: 'Silk blouse',
        price: 18400,
        options: const [
          ProductOption(name: 'Size', values: ['M', 'L']),
        ],
        variants: _stock(
          const [
            ProductOption(name: 'Size', values: ['M', 'L']),
          ],
          const [5, 3],
        ),
      ),
    ];
  }

  static List<ProductVariant> _stock(
    List<ProductOption> options,
    List<int> stock,
  ) {
    final variants = combineVariants(options);
    return [
      for (var i = 0; i < variants.length; i++)
        variants[i].copyWith(stock: stock[i]),
    ];
  }
}
