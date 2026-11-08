import 'package:verdaunt_app/features/inbox/domain/chat_message.dart';
import 'package:verdaunt_app/features/inbox/domain/customer_profile.dart';

enum Channel { whatsapp, instagram }

enum IntentLevel { readyToPay, interested, timeWaster }

class BehaviorNote {
  const BehaviorNote(this.text, {this.warning = false});

  final String text;
  final bool warning;
}

class Conversation {
  Conversation({
    required this.id,
    required this.name,
    required this.initials,
    required this.channel,
    required this.snippet,
    required this.timeLabel,
    required this.unread,
    required this.profile,
    required List<ChatMessage> messages,
    this.intent,
    this.dealValue,
    this.askedLabel,
    this.slaLabel,
    this.chance,
    this.buyerLabel,
    this.previousIntentLabel,
    this.behavior = const [],
  }) : messages = List.of(messages);

  final String id;
  final String name;
  final String initials;
  final Channel channel;
  IntentLevel? intent;
  String snippet;
  String timeLabel;
  int unread;
  final int? dealValue;
  final String? askedLabel;
  final String? slaLabel;
  final String? chance;
  final String? buyerLabel;
  final String? previousIntentLabel;
  final List<BehaviorNote> behavior;
  final CustomerProfile profile;
  final List<ChatMessage> messages;
  bool dealHidden = false;
  bool invoiceSent = false;
  bool accountSent = false;

  bool get verified => profile.verified;
}
