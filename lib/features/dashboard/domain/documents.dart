import 'package:verdaunt_app/core/utilities/money.dart';

/// One billed line on a receipt or invoice.
class DocumentLine {
  const DocumentLine({
    required this.title,
    required this.unitPrice,
    this.quantity = 1,
  });

  final String title;
  final int unitPrice;
  final int quantity;

  int get total => unitPrice * quantity;

  /// "2 × ₦35,000" when more than one unit, otherwise null.
  String? get quantityLabel =>
      quantity > 1 ? '$quantity × ${formatNaira(unitPrice)}' : null;
}

/// The seller printed on a shared document.
class DocumentBusiness {
  const DocumentBusiness({
    required this.name,
    required this.initials,
    this.footnote,
  });

  final String name;
  final String initials;
  final String? footnote;
}

int _sum(List<DocumentLine> lines) =>
    lines.fold(0, (total, line) => total + line.total);

class Receipt {
  const Receipt({
    required this.reference,
    required this.business,
    required this.customer,
    required this.method,
    required this.paidAtLabel,
    required this.lines,
  });

  final String reference;
  final DocumentBusiness business;
  final String customer;
  final String method;
  final String paidAtLabel;
  final List<DocumentLine> lines;

  int get total => _sum(lines);

  String get fileStem => 'receipt-$reference';

  String get shareText => [
    'Receipt $reference from ${business.name}',
    'Paid ${formatNaira(total)} · $paidAtLabel',
    if (business.footnote != null) business.footnote!,
  ].join('\n');
}

/// How the buyer settles an invoice.
sealed class InvoicePayment {
  const InvoicePayment();
}

class BankTransferPayment extends InvoicePayment {
  const BankTransferPayment({
    required this.bank,
    required this.accountNumber,
    required this.accountName,
  });

  final String bank;
  final String accountNumber;
  final String accountName;
}

class PaymentLinkPayment extends InvoicePayment {
  const PaymentLinkPayment({
    required this.url,
    required this.methodsLabel,
    required this.expiresLabel,
  });

  final String url;
  final String methodsLabel;
  final String expiresLabel;
}

class Invoice {
  const Invoice({
    required this.reference,
    required this.business,
    required this.customer,
    required this.issuedLabel,
    required this.dueLabel,
    required this.lines,
    required this.payment,
  });

  final String reference;
  final DocumentBusiness business;
  final String customer;
  final String issuedLabel;
  final String dueLabel;
  final List<DocumentLine> lines;
  final InvoicePayment payment;

  int get total => _sum(lines);

  String get fileStem => 'invoice-$reference';

  /// What a customer needs to pay, as plain text.
  String get paymentText => switch (payment) {
    BankTransferPayment(
      :final bank,
      :final accountNumber,
      :final accountName,
    ) =>
      'Pay to $bank $accountNumber ($accountName)',
    PaymentLinkPayment(:final url) => 'Pay here: $url',
  };

  String get shareText => [
    'Invoice $reference from ${business.name}',
    'Amount due: ${formatNaira(total)} by $dueLabel',
    paymentText,
  ].join('\n');
}
