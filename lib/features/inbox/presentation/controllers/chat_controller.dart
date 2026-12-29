import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/features/inbox/domain/chat_message.dart';
import 'package:verdaunt_app/features/inbox/domain/chat_product.dart';
import 'package:verdaunt_app/features/inbox/presentation/pages/chat_page_args.dart';
import 'package:verdaunt_app/features/inbox/data/crm_local_data.dart';
import 'package:verdaunt_app/features/inbox/domain/conversation.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/inbox/presentation/controllers/inbox_controller.dart';

class ChatController extends GetxController {
  late Conversation conversation;
  final messages = <ChatMessage>[].obs;
  final dealHidden = false.obs;
  final invoiceSent = false.obs;
  final accountSent = false.obs;
  final scrollController = ScrollController();
  var _alive = true;

  void open(dynamic args) {
    final id = args is ChatPageArgs ? args.conversationId : 'blessing';
    conversation = CrmLocalData.find(id);
    conversation.unread = 0;
    messages.assignAll(conversation.messages);
    dealHidden.value = conversation.dealHidden;
    invoiceSent.value = conversation.invoiceSent;
    accountSent.value = conversation.accountSent;
    _notifyInbox();
    _jump(animate: false);
    if (args is ChatPageArgs && args.product != null) {
      sendProduct(args.product!);
    }
  }

  void sendProduct(ChatProductCard product) {
    _push(
      ChatMessage(
        kind: ChatMessageKind.product,
        text: product.name,
        timeLabel: 'Now',
        product: product,
      ),
      snippet: 'Sent ${product.name}',
    );
  }

  void send(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return;
    _push(
      ChatMessage(kind: ChatMessageKind.outgoing, text: text, timeLabel: 'Now'),
      snippet: text,
    );
    if (text.startsWith(CrmLocalData.accountLine)) {
      conversation.accountSent = true;
      accountSent.value = true;
    }
  }

  void sendAccountDetails() {
    if (conversation.accountSent) return;
    final amount = conversation.dealValue;
    final text = amount == null
        ? CrmLocalData.accountLine
        : '${CrmLocalData.accountLine}\nTotal ${formatNaira(amount)}';
    conversation.accountSent = true;
    accountSent.value = true;
    _push(
      ChatMessage(kind: ChatMessageKind.outgoing, text: text, timeLabel: 'Now'),
      snippet: text,
    );
  }

  void sendInvoice() {
    final amount = conversation.dealValue;
    if (conversation.invoiceSent || amount == null) return;
    conversation.invoiceSent = true;
    invoiceSent.value = true;
    final label = formatNaira(amount);
    _push(
      ChatMessage(
        kind: ChatMessageKind.milestone,
        text: 'Invoice sent',
        emphasis: label,
        timeLabel: 'Now',
      ),
      snippet: 'Invoice sent · $label',
    );
  }

  void markNotBuying() {
    if (conversation.dealHidden && conversation.intent == null) return;
    conversation.dealHidden = true;
    conversation.intent = null;
    dealHidden.value = true;
    _push(
      const ChatMessage(
        kind: ChatMessageKind.milestone,
        text: 'Marked not buying',
        timeLabel: 'Now',
      ),
      snippet: 'Marked not buying',
    );
  }

  void _push(ChatMessage message, {required String snippet}) {
    conversation.messages.add(message);
    messages.add(message);
    conversation.snippet = snippet;
    conversation.timeLabel = 'Now';
    conversation.unread = 0;
    _notifyInbox();
    _jump(animate: true);
  }

  void _notifyInbox() {
    // open() runs from the chat page's initState, while the navigator is
    // still building. Refreshing the inbox list here marks its Obx dirty
    // mid-build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_alive || !Get.isRegistered<InboxController>()) return;
      Get.find<InboxController>().items.refresh();
    });
  }

  void _jump({required bool animate}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_alive || !scrollController.hasClients) return;
      final target = scrollController.position.maxScrollExtent;
      if (!animate) {
        scrollController.jumpTo(target);
        return;
      }
      scrollController.animateTo(
        target,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void onClose() {
    _alive = false;
    scrollController.dispose();
    super.onClose();
  }
}
