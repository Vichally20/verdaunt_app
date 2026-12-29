import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:verdaunt_app/features/products/data/products_local_datasource.dart';
import 'package:verdaunt_app/features/products/domain/product.dart';

enum ProductFilter { all, low, out }

enum ProductLayout { list, grid }

/// The merchant's catalogue. One instance for the whole app, because
/// products are reached from Orders, chats and onboarding alike.
class ProductsController extends GetxController {
  ProductsController([
    ProductsLocalDatasource source = const ProductsLocalDatasource(),
    SharedPreferences? prefs,
  ]) : products = source.load().obs,
       _prefs = prefs;

  /// Where the grid / list choice is remembered across launches.
  static const layoutKey = 'products_layout';

  SharedPreferences? _prefs;

  /// Set once the merchant toggles, so a slow restore can't undo it.
  bool _layoutChosen = false;

  /// The shared instance, created on first use.
  static ProductsController get to => Get.isRegistered<ProductsController>()
      ? Get.find<ProductsController>()
      : Get.put(ProductsController(), permanent: true);

  final RxList<Product> products;
  final filter = ProductFilter.all.obs;
  final query = ''.obs;
  final layout = ProductLayout.list.obs;

  @override
  void onInit() {
    super.onInit();
    _restoreLayout();
  }

  void toggleLayout() {
    _layoutChosen = true;
    layout.value = layout.value == ProductLayout.list
        ? ProductLayout.grid
        : ProductLayout.list;
    _saveLayout();
  }

  Future<void> _restoreLayout() async {
    final prefs = await _storage();
    final saved = prefs?.getString(layoutKey);
    if (saved == null || _layoutChosen) return;
    layout.value = ProductLayout.values.firstWhere(
      (value) => value.name == saved,
      orElse: () => ProductLayout.list,
    );
  }

  Future<void> _saveLayout() async {
    final prefs = await _storage();
    await prefs?.setString(layoutKey, layout.value.name);
  }

  /// Null when storage is unavailable, e.g. in widget tests without mocks.
  Future<SharedPreferences?> _storage() async {
    try {
      return _prefs ??= await SharedPreferences.getInstance();
    } catch (_) {
      return null;
    }
  }

  List<Product> get visible {
    final q = query.value.trim().toLowerCase();
    return products.where((p) {
      if (q.isNotEmpty && !p.name.toLowerCase().contains(q)) return false;
      return _matches(p, filter.value);
    }).toList();
  }

  int countFor(ProductFilter value) =>
      products.where((p) => _matches(p, value)).length;

  Product? find(String id) => products.firstWhereOrNull((p) => p.id == id);

  String newId() => 'p${DateTime.now().microsecondsSinceEpoch}';

  /// Adds a new product to the top, or replaces one with the same id.
  void save(Product product) {
    final index = products.indexWhere((p) => p.id == product.id);
    if (index == -1) {
      products.insert(0, product);
    } else {
      products[index] = product;
    }
  }

  /// Adds [additions] (one entry per variant, in order) to stock.
  void restock(String id, List<int> additions) {
    final product = find(id);
    if (product == null) return;
    save(
      product.copyWith(
        variants: [
          for (var i = 0; i < product.variants.length; i++)
            product.variants[i].copyWith(
              stock:
                  product.variants[i].stock +
                  (i < additions.length ? additions[i] : 0),
            ),
        ],
      ),
    );
  }

  bool _matches(Product p, ProductFilter value) => switch (value) {
    ProductFilter.all => true,
    ProductFilter.low => p.level == StockLevel.low,
    ProductFilter.out => p.level == StockLevel.out,
  };
}
