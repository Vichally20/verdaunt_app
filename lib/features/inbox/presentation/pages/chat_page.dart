import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/inbox_routes.dart';
import 'package:verdaunt_app/core/routes/modules/product_routes.dart';
import 'package:verdaunt_app/features/products/presentation/pages/product_share_page.dart'
    show chatCardFor;
import 'package:verdaunt_app/features/products/presentation/widgets/product_widgets.dart'
    show showProductPicker;
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/inbox/domain/chat_message.dart';
import 'package:verdaunt_app/features/inbox/domain/conversation.dart';
import 'package:verdaunt_app/features/inbox/presentation/controllers/chat_controller.dart';
import 'package:verdaunt_app/features/inbox/presentation/widgets/inbox_marks.dart';
import 'package:verdaunt_app/shared/shared.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = Get.find<ChatController>();
  final _draft = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller.open(Get.arguments);
  }

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final conversation = controller.conversation;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _ChatHeader(conversation: conversation),
            Obx(() {
              // Read the observable first: Obx throws when a build reads none,
              // which happened for chats without a deal value.
              final hidden = controller.dealHidden.value;
              if (conversation.dealValue == null || hidden) {
                return const SizedBox.shrink();
              }
              return _DealCard(conversation: conversation);
            }),
            Expanded(
              child: Obx(
                () => ListView.builder(
                  controller: controller.scrollController,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.margin,
                    AppSpacing.md,
                    AppSpacing.margin,
                    AppSpacing.md,
                  ),
                  itemCount: controller.messages.length,
                  itemBuilder: (context, index) =>
                      _MessageView(message: controller.messages[index]),
                ),
              ),
            ),
            _QuickReplies(controller: controller),
            _Composer(
              controller: _draft,
              onSend: _send,
              onAttach: _attachProduct,
            ),
          ],
        ),
      ),
    );
  }

  void _send() {
    controller.send(_draft.text);
    _draft.clear();
  }

  Future<void> _attachProduct() async {
    final product = await showProductPicker(context);
    if (product == null) return;
    controller.sendProduct(chatCardFor(product));
  }
}

class _ChatHeader extends StatelessWidget {
  const _ChatHeader({required this.conversation});

  final Conversation conversation;

  @override
  Widget build(BuildContext context) {
    void openCustomer() =>
        Get.toNamed(InboxRoutes.customer, arguments: conversation.id);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.margin,
        AppSpacing.sm,
        AppSpacing.margin,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          AppIconButton(
            icon: Icons.arrow_back,
            tooltip: 'Back',
            onPressed: Get.back,
          ),
          const SizedBox(width: AppSpacing.gutterSm),
          Expanded(
            child: InkWell(
              onTap: openCustomer,
              borderRadius: AppRadius.borderMd,
              child: Row(
                children: [
                  AppAvatar(
                    initials: conversation.initials,
                    size: 40,
                    channel: appChannel(conversation.channel),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                conversation.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.bodyLg.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            if (conversation.verified) ...[
                              const SizedBox(width: 4),
                              Icon(
                                Icons.verified_rounded,
                                size: 15,
                                color: context.palette.income,
                              ),
                            ],
                          ],
                        ),
                        Text(
                          conversation.channel == Channel.whatsapp
                              ? 'WhatsApp'
                              : 'Instagram',
                          style: AppTypography.bodySm.copyWith(
                            color: context.palette.outline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          AppIconButton(
            icon: Icons.person_outline_rounded,
            tooltip: 'Customer',
            onPressed: openCustomer,
          ),
        ],
      ),
    );
  }
}

/// Deal at a glance. Tap to reveal why the buyer is likely to pay.
class _DealCard extends StatefulWidget {
  const _DealCard({required this.conversation});

  final Conversation conversation;

  @override
  State<_DealCard> createState() => _DealCardState();
}

class _DealCardState extends State<_DealCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.conversation;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.margin,
        AppSpacing.xs,
        AppSpacing.margin,
        0,
      ),
      child: AppCard(
        padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
        onTap: () => setState(() => _open = !_open),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (c.intent != null) intentChip(c.intent!),
                      const SizedBox(height: 8),
                      AmountText(c.dealValue!, size: 28),
                    ],
                  ),
                ),
                if (c.slaLabel != null)
                  StatusChip(
                    label: 'Reply in ${c.slaLabel}',
                    tone: ChipTone.warning,
                    icon: Icons.schedule_rounded,
                  ),
                Icon(
                  _open
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: context.palette.outline,
                ),
              ],
            ),
            if (_open) ...[
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (c.chance != null)
                    StatusChip(
                      label: '${c.chance} chance',
                      tone: ChipTone.positive,
                    ),
                  if (c.buyerLabel != null) StatusChip(label: c.buyerLabel!),
                  for (final note in c.behavior)
                    StatusChip(
                      label: note.text,
                      tone: note.warning ? ChipTone.warning : ChipTone.neutral,
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return switch (message.kind) {
      ChatMessageKind.divider => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Center(child: Eyebrow(message.text)),
      ),
      ChatMessageKind.milestone => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Center(
          child: StatusChip(
            label: message.emphasis == null
                ? message.text
                : '${message.text} · ${message.emphasis}',
            icon: Icons.auto_awesome_outlined,
          ),
        ),
      ),
      ChatMessageKind.incoming => _Bubble(message: message, mine: false),
      ChatMessageKind.outgoing => _Bubble(message: message, mine: true),
      ChatMessageKind.product => _ProductBubble(message: message),
    };
  }
}

/// Outgoing product card: placeholder photo, name, price, stock, View.
class _ProductBubble extends StatelessWidget {
  const _ProductBubble({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final product = message.product!;
    final palette = context.palette;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 250,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: palette.graphite,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(22),
                topRight: Radius.circular(22),
                bottomLeft: Radius.circular(22),
                bottomRight: Radius.circular(6),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppColors.champagne,
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: const Icon(
                    Icons.sell_outlined,
                    size: 40,
                    color: AppColors.outline,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: AppTypography.bodyLg.copyWith(
                          fontWeight: FontWeight.w600,
                          color: palette.onPrimary,
                        ),
                      ),
                      Text(
                        product.priceLabel,
                        style: AppTypography.headlineMd.copyWith(
                          fontWeight: FontWeight.w300,
                          color: palette.onPrimary,
                        ),
                      ),
                      Text(
                        product.detail,
                        style: AppTypography.bodySm.copyWith(
                          color: palette.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 6, 4, 4),
                  child: Material(
                    color: palette.onPrimary.withValues(alpha: 0.12),
                    shape: const StadiumBorder(),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => Get.toNamed(
                        ProductRoutes.detail,
                        arguments: product.productId,
                      ),
                      child: SizedBox(
                        height: 36,
                        child: Center(
                          child: Text(
                            'View product',
                            style: AppTypography.labelLg.copyWith(
                              fontWeight: FontWeight.w600,
                              color: palette.onPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (message.timeLabel.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4, right: 6),
              child: Text(
                message.timeLabel,
                style: AppTypography.labelSm.copyWith(
                  color: palette.outline,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message, required this.mine});

  final ChatMessage message;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    const r = Radius.circular(22);
    const tail = Radius.circular(6);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: mine
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * 0.75,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: mine
                    ? context.palette.graphite
                    : context.palette.surfaceContainerLowest,
                borderRadius: BorderRadius.only(
                  topLeft: r,
                  topRight: r,
                  bottomLeft: mine ? r : tail,
                  bottomRight: mine ? tail : r,
                ),
                boxShadow: mine ? null : AppShadows.soft,
              ),
              child: Text(
                message.text,
                style: AppTypography.bodyLg.copyWith(
                  color: mine
                      ? context.palette.onPrimary
                      : context.palette.onSurface,
                ),
              ),
            ),
          ),
          if (message.timeLabel.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4, left: 6, right: 6),
              child: Text(
                message.timeLabel,
                style: AppTypography.labelSm.copyWith(
                  color: context.palette.outline,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _QuickReplies extends StatelessWidget {
  const _QuickReplies({required this.controller});

  final ChatController controller;

  @override
  Widget build(BuildContext context) {
    final amount = controller.conversation.dealValue;

    return Obx(() {
      final actions = <Widget>[
        if (!controller.accountSent.value)
          AppButton(
            label: 'Send account',
            icon: Icons.account_balance_outlined,
            small: true,
            onPressed: controller.sendAccountDetails,
          ),
        if (amount != null && !controller.invoiceSent.value)
          AppButton(
            label: 'Invoice ${formatNaira(amount)}',
            icon: Icons.receipt_long_outlined,
            small: true,
            variant: AppButtonVariant.secondary,
            onPressed: controller.sendInvoice,
          ),
        if (!controller.dealHidden.value &&
            controller.conversation.intent != null)
          AppButton(
            label: 'Not buying',
            small: true,
            variant: AppButtonVariant.secondary,
            onPressed: controller.markNotBuying,
          ),
      ];
      if (actions.isEmpty) return const SizedBox.shrink();
      return SizedBox(
        height: 48,
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.margin,
            0,
            AppSpacing.margin,
            12,
          ),
          scrollDirection: Axis.horizontal,
          itemCount: actions.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (_, index) => actions[index],
        ),
      );
    });
  }
}

class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.onSend,
    required this.onAttach,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onAttach;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.margin,
        0,
        AppSpacing.margin,
        AppSpacing.md,
      ),
      child: Row(
        children: [
          AppIconButton(
            icon: Icons.sell_outlined,
            tooltip: 'Attach product',
            size: 52,
            onPressed: onAttach,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: AppTextField(
              hint: 'Message',
              controller: controller,
              textCapitalization: TextCapitalization.sentences,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          AppIconButton(
            icon: Icons.arrow_upward_rounded,
            tooltip: 'Send',
            dark: true,
            size: 52,
            onPressed: onSend,
          ),
        ],
      ),
    );
  }
}
