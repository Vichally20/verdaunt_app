/// A product sent into a chat, frozen at the moment it was shared.
class ChatProductCard {
  const ChatProductCard({
    required this.productId,
    required this.name,
    required this.priceLabel,
    required this.detail,
  });

  final String productId;
  final String name;
  final String priceLabel;

  /// e.g. "6 variants · 18 in stock".
  final String detail;
}
