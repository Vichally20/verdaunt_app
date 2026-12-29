import 'package:verdaunt_app/features/inbox/domain/chat_product.dart';

enum ChatMessageKind { divider, incoming, outgoing, milestone, product }

class ChatMessage {
  const ChatMessage({
    required this.kind,
    required this.text,
    this.timeLabel = '',
    this.emphasis,
    this.product,
  });

  final ChatMessageKind kind;
  final String text;
  final String timeLabel;
  final String? emphasis;

  /// Set when [kind] is [ChatMessageKind.product].
  final ChatProductCard? product;
}
