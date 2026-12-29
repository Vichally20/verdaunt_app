import 'package:verdaunt_app/core/utilities/money.dart';

/// Two or fewer units counts as running low.
const lowStockThreshold = 2;

enum StockLevel { ok, low, out }

StockLevel stockLevelOf(int units) {
  if (units <= 0) return StockLevel.out;
  if (units <= lowStockThreshold) return StockLevel.low;
  return StockLevel.ok;
}

/// Decides the placeholder art when a product has no photo yet.
enum ProductKind { apparel, goods }

/// A dimension a product varies by, such as Size or Colour.
class ProductOption {
  const ProductOption({required this.name, required this.values});

  final String name;
  final List<String> values;

  bool get isColour => const ['colour', 'color'].contains(name.toLowerCase());

  ProductOption copyWith({String? name, List<String>? values}) {
    return ProductOption(
      name: name ?? this.name,
      values: values ?? this.values,
    );
  }
}

/// One sellable combination, e.g. Black · S, with its own stock.
///
/// A product without options has a single variant with no [values].
class ProductVariant {
  const ProductVariant({required this.values, required this.stock});

  final List<String> values;
  final int stock;

  String get label => values.join(' · ');

  StockLevel get level => stockLevelOf(stock);

  ProductVariant copyWith({int? stock}) {
    return ProductVariant(values: values, stock: stock ?? this.stock);
  }
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.variants,
    this.kind = ProductKind.apparel,
    this.options = const [],
    this.photos = const [],
  });

  final String id;
  final String name;

  /// Naira, whole units. Every variant sells at this price.
  final int price;
  final ProductKind kind;
  final List<ProductOption> options;
  final List<ProductVariant> variants;

  /// Local file paths, first one is the cover.
  final List<String> photos;

  bool get hasVariants => options.isNotEmpty;

  int get stock => variants.fold(0, (total, v) => total + v.stock);

  StockLevel get level => stockLevelOf(stock);

  int get soldOutVariants =>
      variants.where((v) => v.level == StockLevel.out).length;

  int get lowVariants =>
      variants.where((v) => v.level == StockLevel.low).length;

  String get priceLabel => formatNaira(price);

  /// "₦35,000 · 6 variants" or just the price.
  String get metaLabel =>
      hasVariants ? '$priceLabel · ${variants.length} variants' : priceLabel;

  String get stockLabel => switch (level) {
    StockLevel.out => 'Sold out',
    StockLevel.low => '$stock left',
    StockLevel.ok => '$stock in stock',
  };

  /// "S · M · L — Black · Brown"
  String get optionsSummary =>
      options.map((o) => o.values.join(' · ')).join(' — ');

  String shareText(String businessName, String link) => [
    '$name · $priceLabel',
    for (final option in options) '${option.name}: ${option.values.join(', ')}',
    'Order from $businessName: $link',
  ].join('\n');

  Product copyWith({
    String? name,
    int? price,
    ProductKind? kind,
    List<ProductOption>? options,
    List<ProductVariant>? variants,
    List<String>? photos,
  }) {
    return Product(
      id: id,
      name: name ?? this.name,
      price: price ?? this.price,
      kind: kind ?? this.kind,
      options: options ?? this.options,
      variants: variants ?? this.variants,
      photos: photos ?? this.photos,
    );
  }
}

/// Every combination of [options], first option outermost. Stock carries
/// over from [previous] for combinations that already existed.
List<ProductVariant> combineVariants(
  List<ProductOption> options, {
  List<ProductVariant> previous = const [],
}) {
  final filled = options.where((o) => o.values.isNotEmpty).toList();
  if (filled.isEmpty) {
    final carried = previous.length == 1 && previous.single.values.isEmpty
        ? previous.single.stock
        : 0;
    return [ProductVariant(values: const [], stock: carried)];
  }

  var combos = <List<String>>[[]];
  for (final option in filled) {
    combos = [
      for (final combo in combos)
        for (final value in option.values) [...combo, value],
    ];
  }

  final stockByLabel = {for (final v in previous) v.label: v.stock};
  return [
    for (final values in combos)
      ProductVariant(
        values: values,
        stock: stockByLabel[values.join(' · ')] ?? 0,
      ),
  ];
}
