enum ChatMessageKind { divider, incoming, outgoing, milestone }

class ChatMessage {
  const ChatMessage({
    required this.kind,
    required this.text,
    this.timeLabel = '',
    this.emphasis,
  });

  final ChatMessageKind kind;
  final String text;
  final String timeLabel;
  final String? emphasis;
}
