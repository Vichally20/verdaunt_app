import 'package:verdaunt_app/features/inbox/domain/chat_product.dart';

class ChatPageArgs {
  const ChatPageArgs({required this.conversationId, this.product});

  final String conversationId;

  /// Sent into the chat as soon as it opens.
  final ChatProductCard? product;
}
