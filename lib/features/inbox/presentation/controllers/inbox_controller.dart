import 'package:get/get.dart';
import 'package:verdaunt_app/features/inbox/data/crm_local_data.dart';
import 'package:verdaunt_app/features/inbox/domain/conversation.dart';

enum InboxFilter { all, readyToPay, whatsapp, instagram }

class InboxController extends GetxController {
  final items = CrmLocalData.conversations;
  final filter = InboxFilter.all.obs;
  final query = ''.obs;

  List<Conversation> get visible {
    final q = query.value.trim().toLowerCase();
    return items.where((item) {
      if (!_matches(item, filter.value)) return false;
      if (q.isEmpty) return true;
      final haystack = '${item.name} ${item.snippet} ${item.profile.phone}'
          .toLowerCase();
      return haystack.contains(q);
    }).toList();
  }

  int countFor(InboxFilter value) {
    return items.where((item) => _matches(item, value)).length;
  }

  /// Value of conversations ready to pay, shown as the inbox forecast.
  int get readyValue {
    return items
        .where((item) => item.intent == IntentLevel.readyToPay)
        .fold<int>(0, (sum, item) => sum + (item.dealValue ?? 0));
  }

  int get unreadCount => items.fold<int>(0, (sum, item) => sum + item.unread);

  void selectFilter(InboxFilter value) => filter.value = value;

  void setQuery(String value) => query.value = value;

  bool _matches(Conversation item, InboxFilter value) {
    return switch (value) {
      InboxFilter.all => true,
      InboxFilter.readyToPay => item.intent == IntentLevel.readyToPay,
      InboxFilter.whatsapp => item.channel == Channel.whatsapp,
      InboxFilter.instagram => item.channel == Channel.instagram,
    };
  }
}
