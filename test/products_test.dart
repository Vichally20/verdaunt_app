import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:verdaunt_app/core/routes/modules/inbox_routes.dart';
import 'package:verdaunt_app/core/routes/modules/onboarding_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/inbox/presentation/pages/chat_page_args.dart';
import 'package:verdaunt_app/features/onboarding/onboarding_demo.dart';
import 'package:verdaunt_app/features/products/domain/product.dart';
import 'package:verdaunt_app/features/products/presentation/controller/products_controller.dart';
import 'package:verdaunt_app/features/products/presentation/pages/product_share_page.dart';
import 'package:verdaunt_app/features/products/presentation/pages/product_variants_page.dart';
import 'package:verdaunt_app/features/products/presentation/product_args.dart';

import 'test_helpers.dart';

Future<void> _openProducts(WidgetTester tester) async {
  await pumpDashboard(tester);
  await tapText(tester, 'Orders');
  await tapText(tester, 'Products');
}

Future<void> _fillAndSave(WidgetTester tester, String name) async {
  await tester.enterText(
    find.widgetWithText(TextField, 'e.g. Corduroy Jacket'),
    name,
  );
  await tester.enterText(find.widgetWithText(TextField, '0'), '25000');
  await tester.pumpAndSettle();
  await tapText(tester, 'Save product');
}

void main() {
  tearDown(Get.reset);

  group('model', () {
    test('combining options carries stock for existing variants', () {
      const colour = ProductOption(name: 'Colour', values: ['Black']);
      const size = ProductOption(name: 'Size', values: ['S', 'M']);
      final first = combineVariants([colour, size]);
      expect(first.map((v) => v.label), ['Black · S', 'Black · M']);

      final stocked = [first[0].copyWith(stock: 3), first[1]];
      final grown = combineVariants([
        colour.copyWith(values: ['Black', 'Brown']),
        size,
      ], previous: stocked);
      expect(grown.length, 4);
      expect(grown.first.stock, 3);
      expect(grown.last.label, 'Brown · M');
      expect(grown.last.stock, 0);
    });

    test('demo catalogue filters by stock level', () {
      final controller = ProductsController();
      expect(controller.countFor(ProductFilter.all), 6);
      expect(controller.countFor(ProductFilter.low), 2);
      expect(controller.countFor(ProductFilter.out), 1);
    });

    test('restock adds per variant', () {
      final controller = ProductsController();
      final jacket = controller.find('corduroy-jacket')!;
      expect(jacket.stock, 18);
      controller.restock(jacket.id, [0, 0, 4, 0, 0, 0]);
      final after = controller.find(jacket.id)!;
      expect(after.stock, 22);
      expect(after.variants[2].label, 'Black · L');
      expect(after.variants[2].stock, 4);
    });
  });

  testWidgets('orders tab switches to products and filters', (tester) async {
    await _openProducts(tester);

    expect(find.text('Corduroy Jacket'), findsOneWidget);
    expect(find.text('18 in stock'), findsOneWidget);

    await tap(tester, find.text('Sold out').first);
    expect(find.text('Ankara two-piece'), findsOneWidget);
    expect(find.text('Corduroy Jacket'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('products switch between list and grid', (tester) async {
    await _openProducts(tester);
    expect(find.byTooltip('Show as grid'), findsOneWidget);

    await tap(tester, find.byTooltip('Show as grid'));
    expect(find.byTooltip('Show as list'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('Corduroy Jacket'), findsOneWidget);
    expect(find.text('₦35,000'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tapText(tester, 'Corduroy Jacket');
    expect(find.text('Stock'), findsOneWidget);
    await tap(tester, find.byTooltip('Back'));
    expect(find.byType(GridView), findsOneWidget);

    // Opening the tile scrolled it to the top, so the toggle sits above the
    // viewport; tap() scrolls it back into view.
    await tap(tester, find.byTooltip('Show as list', skipOffstage: false));
    expect(find.byType(GridView), findsNothing);
    expect(find.text('₦35,000 · 6 variants'), findsOneWidget);
  });

  testWidgets('grid choice is saved and restored', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await _openProducts(tester);
    await tap(tester, find.byTooltip('Show as grid'));

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(ProductsController.layoutKey), 'grid');

    // A fresh controller, as after a relaunch, comes back in grid.
    Get.delete<ProductsController>(force: true);
    final restored = ProductsController.to;
    await tester.pumpAndSettle();
    expect(restored.layout.value, ProductLayout.grid);
  });

  testWidgets('add a product and land back on the list', (tester) async {
    await _openProducts(tester);
    await tap(tester, find.byTooltip('Add product'));
    expect(find.text('New product'), findsOneWidget);

    await _fillAndSave(tester, 'Leather Tote');
    expect(find.text('Product added'), findsOneWidget);
    expect(find.text('Leather Tote'), findsOneWidget);

    await tapText(tester, 'Done');
    expect(find.text('Leather Tote'), findsOneWidget);
    expect(find.text('Corduroy Jacket'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('restock from product detail', (tester) async {
    await _openProducts(tester);
    await tapText(tester, 'Corduroy Jacket');
    expect(find.text('Stock'), findsOneWidget);

    await tapText(tester, 'Restock');
    // Sold out gets 4, the two low variants get 2 each.
    expect(find.text('Add 8 to stock'), findsOneWidget);
    await tapText(tester, 'Add 8 to stock');
    expect(find.text('26 in stock'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('variants page adds sizes and sets stock', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.light,
        home: const ProductVariantsPage(
          args: VariantsArgs(options: [], variants: [], price: 35000),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tapText(tester, 'Add sizes');
    await tapText(tester, 'S');
    await tapText(tester, 'M');
    await tapText(tester, 'Add 2');

    expect(find.text('0 in stock'), findsOneWidget);
    await tap(tester, find.byTooltip('More S').first);
    expect(find.text('1 in stock'), findsOneWidget);
    expect(find.text('All variants sell at ₦35,000'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a product sent into chat shows as a card', (tester) async {
    await pumpDashboard(tester);
    final jacket = ProductsController.to.find('corduroy-jacket')!;
    Get.toNamed(
      InboxRoutes.chat,
      arguments: ChatPageArgs(
        conversationId: 'tunde',
        product: chatCardFor(jacket),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('View product'), findsOneWidget);
    expect(find.text('₦35,000'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('first product from onboarding ticks the step', (tester) async {
    await pumpApp(tester);
    Get.toNamed(OnboardingRoutes.ready);
    await tester.pumpAndSettle();
    expect(OnboardingProgress.product, isFalse);

    await tapText(tester, 'Add');
    await _fillAndSave(tester, 'Ankara Wrap');
    expect(OnboardingProgress.product, isTrue);

    await tapText(tester, 'Done');
    expect(find.text('First product'), findsOneWidget);
    expect(find.text('Add'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
