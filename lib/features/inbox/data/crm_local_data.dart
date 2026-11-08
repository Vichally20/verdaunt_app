import 'package:get/get.dart';
import 'package:verdaunt_app/features/inbox/domain/chat_message.dart';
import 'package:verdaunt_app/features/inbox/domain/customer_profile.dart';
import 'package:verdaunt_app/features/inbox/domain/conversation.dart';

class CrmLocalData {
  static const accountLine = "GTBank · 0123456789 · Joy's Apparel";
  static const agentInitials = 'JA';
  static const allCount = 1131;
  static const whatsappCount = 1058;

  static final conversations = <Conversation>[
    Conversation(
      id: 'blessing',
      name: 'Blessing Nwosu',
      initials: 'BN',
      channel: Channel.whatsapp,
      intent: IntentLevel.readyToPay,
      snippet: 'Ok send your account details',
      timeLabel: '9m ago',
      unread: 1,
      dealValue: 48500,
      askedLabel: 'Asked 9m ago',
      slaLabel: '11m',
      chance: 'High',
      buyerLabel: 'Repeat buyer',
      previousIntentLabel: 'Was Interested 20m ago',
      behavior: const [
        BehaviorNote('Bought twice before'),
        BehaviorNote('Waiting 9 min for you', warning: true),
      ],
      profile: const CustomerProfile(
        name: 'Blessing Nwosu',
        phone: '+234 806 ••• 2231',
        address: 'Lekki Phase 1, Lagos',
        points: 1450,
        tier: 'Gold',
        verified: true,
        orders: [
          CustomerOrder(
            title: '2-in-1 blender',
            whenLabel: 'Today',
            amount: 48500,
            paymentTag: 'Pending',
          ),
          CustomerOrder(
            title: 'Ankara two-piece',
            whenLabel: '12 Aug',
            amount: 22000,
            paymentTag: 'Paid',
          ),
          CustomerOrder(
            title: 'Silk blouse',
            whenLabel: '3 Sep',
            amount: 18400,
            paymentTag: 'Paid',
          ),
        ],
      ),
      messages: const [
        ChatMessage(kind: ChatMessageKind.divider, text: 'Today'),
        ChatMessage(
          kind: ChatMessageKind.incoming,
          text: 'Good afternoon. Do you still have the 2-in-1 blender?',
          timeLabel: '2:04 PM',
        ),
        ChatMessage(
          kind: ChatMessageKind.outgoing,
          text: "Yes we do! It's ₦45,000, 1 year warranty.",
          timeLabel: '2:06 PM',
        ),
        ChatMessage(
          kind: ChatMessageKind.incoming,
          text: 'How much is delivery to Lekki?',
          timeLabel: '2:07 PM',
        ),
        ChatMessage(
          kind: ChatMessageKind.milestone,
          text: 'Asked about delivery · now',
          emphasis: 'Interested',
          timeLabel: '2:07 PM',
        ),
        ChatMessage(
          kind: ChatMessageKind.outgoing,
          text: '₦3,500 to Lekki. It arrives tomorrow morning.',
          timeLabel: '2:09 PM',
        ),
        ChatMessage(
          kind: ChatMessageKind.incoming,
          text: 'Ok send your account details',
          timeLabel: '2:11 PM',
        ),
      ],
    ),
    Conversation(
      id: 'tunde',
      name: 'Tunde Bakare',
      initials: 'TB',
      channel: Channel.whatsapp,
      intent: IntentLevel.readyToPay,
      snippet: "I'll take 2. Where do I pay?",
      timeLabel: '14m ago',
      unread: 2,
      profile: const CustomerProfile(
        name: 'Tunde Bakare',
        phone: '',
        address: '',
        points: 0,
        tier: '',
        orders: [],
      ),
      messages: const [
        ChatMessage(kind: ChatMessageKind.divider, text: 'Today'),
        ChatMessage(
          kind: ChatMessageKind.incoming,
          text: 'Is the black one still in stock?',
          timeLabel: '2:01 PM',
        ),
        ChatMessage(
          kind: ChatMessageKind.incoming,
          text: "I'll take 2. Where do I pay?",
          timeLabel: '2:12 PM',
        ),
      ],
    ),
    Conversation(
      id: 'chioma',
      name: "Chioma's Closet",
      initials: 'CC',
      channel: Channel.instagram,
      intent: IntentLevel.interested,
      snippet: 'How much is delivery to Abuja?',
      timeLabel: '32m ago',
      unread: 1,
      profile: const CustomerProfile(
        name: "Chioma's Closet",
        phone: '',
        address: '',
        points: 0,
        tier: '',
        orders: [],
      ),
      messages: const [
        ChatMessage(kind: ChatMessageKind.divider, text: 'Today'),
        ChatMessage(
          kind: ChatMessageKind.incoming,
          text: 'How much is delivery to Abuja?',
          timeLabel: '1:38 PM',
        ),
      ],
    ),
    Conversation(
      id: 'ade',
      name: 'Ade Oyelaran',
      initials: 'AO',
      channel: Channel.whatsapp,
      snippet: 'Thank you 🙏',
      timeLabel: '1h ago',
      unread: 0,
      profile: const CustomerProfile(
        name: 'Ade Oyelaran',
        phone: '',
        address: '',
        points: 0,
        tier: '',
        orders: [],
      ),
      messages: const [
        ChatMessage(kind: ChatMessageKind.divider, text: 'Today'),
        ChatMessage(
          kind: ChatMessageKind.incoming,
          text: 'Thank you 🙏',
          timeLabel: '1:10 PM',
        ),
      ],
    ),
    Conversation(
      id: 'lead-234',
      name: '+2348034471902',
      initials: '+2',
      channel: Channel.whatsapp,
      intent: IntentLevel.timeWaster,
      snippet: 'Is it still available?',
      timeLabel: '2h ago',
      unread: 0,
      profile: const CustomerProfile(
        name: '+2348034471902',
        phone: '+2348034471902',
        address: '',
        points: 0,
        tier: '',
        orders: [],
      ),
      messages: const [
        ChatMessage(kind: ChatMessageKind.divider, text: 'Today'),
        ChatMessage(
          kind: ChatMessageKind.incoming,
          text: 'Is it still available?',
          timeLabel: '12:20 PM',
        ),
      ],
    ),
  ].obs;

  static Conversation find(String id) {
    return conversations.firstWhere((item) => item.id == id);
  }
}
