import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/dashboard/data/documents_local_datasource.dart';
import 'package:verdaunt_app/features/dashboard/domain/dashboard.dart';
import 'package:verdaunt_app/features/dashboard/domain/documents.dart';
import 'package:verdaunt_app/features/dashboard/presentation/pages/invoice_page.dart';
import 'package:verdaunt_app/features/dashboard/presentation/pages/receipt_page.dart';

const _source = DocumentsLocalDatasource();

const _pending = StoreOrder(
  id: 'VR-8495',
  customer: 'Tunde Bakare',
  initials: 'TB',
  item: '2× Corduroy Jacket',
  amount: 70000,
  status: OrderStatus.pending,
  timeLabel: '8m ago',
);

Future<void> _pump(
  WidgetTester tester,
  Widget page, {
  bool dark = false,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    GetMaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: page,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('invoice splits quantity from the order item', () {
    final invoice = _source.invoiceFor(_pending, paymentLink: false);
    final line = invoice.lines.single;
    expect(line.title, 'Corduroy Jacket');
    expect(line.quantity, 2);
    expect(line.unitPrice, 35000);
    expect(invoice.total, 70000);
    expect(invoice.payment, isA<BankTransferPayment>());
  });

  test('marking an invoice paid keeps its lines and reference', () {
    final invoice = _source.invoiceFor(_pending);
    final receipt = _source.receiptForInvoice(invoice);
    expect(receipt.reference, 'VR-8495');
    expect(receipt.total, 70000);
    expect(receipt.method, 'Payment link');
  });

  testWidgets('receipt renders without overflow', (tester) async {
    await _pump(tester, ReceiptPage(receipt: _source.demoReceipt()));
    expect(find.text('Payment received'), findsOneWidget);
    expect(find.text('₦48,500'), findsWidgets);
    expect(find.text('Share receipt'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('receipt renders in dark mode', (tester) async {
    await _pump(
      tester,
      ReceiptPage(receipt: _source.demoReceipt()),
      dark: true,
    );
    expect(find.text('Payment received'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('bank transfer invoice shows account and Mark paid', (
    tester,
  ) async {
    await _pump(
      tester,
      InvoicePage(invoice: _source.invoiceFor(_pending, paymentLink: false)),
    );
    expect(find.text('0123456789'), findsOneWidget);
    expect(find.text('Mark paid'), findsOneWidget);
    expect(find.text('2 × ₦35,000'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('payment link invoice shows QR and opens share sheet', (
    tester,
  ) async {
    await _pump(tester, InvoicePage(invoice: _source.invoiceFor(_pending)));
    expect(find.text('Scan or tap to pay'), findsOneWidget);
    expect(find.text('Copy link'), findsOneWidget);

    await tester.tap(find.text('Send invoice'));
    await tester.pumpAndSettle();
    expect(find.text('WhatsApp'), findsOneWidget);
    expect(find.text('PDF'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
