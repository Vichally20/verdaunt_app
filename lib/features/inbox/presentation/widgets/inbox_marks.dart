import 'package:verdaunt_app/features/inbox/domain/conversation.dart';
import 'package:verdaunt_app/shared/shared.dart';

AppChannel appChannel(Channel channel) {
  return switch (channel) {
    Channel.whatsapp => AppChannel.whatsapp,
    Channel.instagram => AppChannel.instagram,
  };
}

String intentLabel(IntentLevel intent) {
  return switch (intent) {
    IntentLevel.readyToPay => 'Ready to pay',
    IntentLevel.interested => 'Interested',
    IntentLevel.timeWaster => 'Low intent',
  };
}

ChipTone intentTone(IntentLevel intent) {
  return switch (intent) {
    IntentLevel.readyToPay => ChipTone.positive,
    IntentLevel.interested => ChipTone.warning,
    IntentLevel.timeWaster => ChipTone.negative,
  };
}

StatusChip intentChip(IntentLevel intent) {
  return StatusChip(
    label: intentLabel(intent),
    tone: intentTone(intent),
    dot: true,
  );
}
