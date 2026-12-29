import 'package:verdaunt_app/features/dashboard/domain/dashboard.dart';
import 'package:verdaunt_app/features/dashboard/domain/documents.dart';

/// Builds receipts and invoices from orders until a billing backend exists.
class DocumentsLocalDatasource {
  const DocumentsLocalDatasource();

  static const business = DocumentBusiness(
    name: "Joy's Apparel",
    initials: 'JA',
    footnote: 'Thank you for shopping with us',
  );

  static const bankDetails = BankTransferPayment(
    bank: 'GTBank',
    accountNumber: '0123456789',
    accountName: "Joy's Apparel",
  );

  static const _demoOrder = StoreOrder(
    id: 'VR-8492',
    customer: 'Blessing Nwosu',
    initials: 'BN',
    item: 'Power Blender 800W',
    amount: 48500,
    status: OrderStatus.paid,
    timeLabel: '2:14 PM',
  );

  Receipt demoReceipt() => receiptFor(_demoOrder);

  Invoice demoInvoice() => invoiceFor(
    const StoreOrder(
      id: 'VR-8494',
      customer: 'Chioma Okonjo',
      initials: 'CO',
      item: 'Silk Maxi Dress',
      amount: 31500,
      status: OrderStatus.pending,
      timeLabel: '42m ago',
    ),
  );

  Receipt receiptFor(StoreOrder order) {
    final today = _formatDate(DateTime.now());

    // The blender sale has its breakdown in the chat thread.
    if (order.id == _demoOrder.id) {
      return Receipt(
        reference: order.id,
        business: business,
        customer: order.customer,
        method: 'GTBank transfer',
        paidAtLabel: '$today · ${order.timeLabel}',
        lines: const [
          DocumentLine(title: '2-in-1 blender', unitPrice: 45000),
          DocumentLine(title: 'Delivery · Lekki', unitPrice: 3500),
        ],
      );
    }

    return Receipt(
      reference: order.id,
      business: business,
      customer: order.customer,
      method: 'Bank transfer',
      paidAtLabel: order.timeLabel.contains(':')
          ? '$today · ${order.timeLabel}'
          : order.timeLabel,
      lines: [_lineFor(order)],
    );
  }

  Invoice invoiceFor(StoreOrder order, {bool paymentLink = true}) {
    final now = DateTime.now();
    final due = _formatDate(now.add(const Duration(days: 2)));

    return Invoice(
      reference: order.id,
      business: business,
      customer: order.customer,
      issuedLabel: _formatDate(now),
      dueLabel: due,
      lines: [_lineFor(order)],
      payment: paymentLink
          ? PaymentLinkPayment(
              // Placeholder until payment links come from the payments API.
              url: 'https://pay.example.com/${order.id}',
              methodsLabel: 'Card · Transfer · USSD',
              expiresLabel: _shortDate(now.add(const Duration(days: 2))),
            )
          : bankDetails,
    );
  }

  /// The receipt issued when an invoice is marked paid.
  Receipt receiptForInvoice(Invoice invoice) {
    final now = DateTime.now();
    return Receipt(
      reference: invoice.reference,
      business: invoice.business,
      customer: invoice.customer,
      method: switch (invoice.payment) {
        BankTransferPayment(:final bank) => '$bank transfer',
        PaymentLinkPayment() => 'Payment link',
      },
      paidAtLabel: '${_formatDate(now)} · ${_formatTime(now)}',
      lines: invoice.lines,
    );
  }

  /// Splits "2× Corduroy Jacket" into quantity and title.
  DocumentLine _lineFor(StoreOrder order) {
    final match = RegExp(r'^(\d+)\s*×\s*(.+)$').firstMatch(order.item);
    if (match == null) {
      return DocumentLine(title: order.item, unitPrice: order.amount);
    }
    final quantity = int.parse(match.group(1)!);
    return DocumentLine(
      title: match.group(2)!,
      quantity: quantity,
      unitPrice: order.amount ~/ quantity,
    );
  }
}

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String _formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

String _shortDate(DateTime d) => '${d.day} ${_months[d.month - 1]}';

String _formatTime(DateTime d) {
  final hour = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final minute = d.minute.toString().padLeft(2, '0');
  return '$hour:$minute ${d.hour < 12 ? 'AM' : 'PM'}';
}
