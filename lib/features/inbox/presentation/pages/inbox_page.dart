import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/inbox_routes.dart';
import 'package:verdaunt_app/core/shell/main_shell.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/inbox/domain/conversation.dart';
import 'package:verdaunt_app/features/inbox/presentation/controllers/inbox_controller.dart';
import 'package:verdaunt_app/features/inbox/presentation/pages/chat_page_args.dart';
import 'package:verdaunt_app/features/inbox/presentation/widgets/inbox_marks.dart';
import 'package:verdaunt_app/shared/shared.dart';

class InboxPage extends GetView<InboxController> {
  const InboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Obx(() {
        // Read the reactive list so chat updates repaint the rows.
        controller.items.length;
        final items = controller.visible;
        return CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: PageTitle(title: 'Inbox')),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.margin,
                ),
                child: AppTextField(
                  hint: 'Search chats',
                  onChanged: controller.setQuery,
                  prefix: Padding(
                    padding: const EdgeInsets.only(left: 18, right: 10),
                    child: Icon(
                      Icons.search_rounded,
                      size: 20,
                      color: context.palette.outline,
                    ),
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md)),
            SliverToBoxAdapter(
              child: FilterPills<InboxFilter>(
                options: InboxFilter.values,
                selected: controller.filter.value,
                onSelected: controller.selectFilter,
                labelOf: _filterLabel,
                countOf: controller.countFor,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),
            if (controller.filter.value == InboxFilter.all &&
                controller.readyValue > 0)
              SliverToBoxAdapter(child: _ReadyStrip(controller: controller)),
            if (items.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Center(
                    child: Text(
                      'No chats found',
                      style: AppTypography.bodyMd.copyWith(
                        color: context.palette.outline,
                      ),
                    ),
                  ),
                ),
              )
            else
              SliverList.builder(
                itemCount: items.length,
                itemBuilder: (context, index) =>
                    _ConversationRow(item: items[index]),
              ),
            const SliverToBoxAdapter(
              child: SizedBox(height: shellDockClearance),
            ),
          ],
        );
      }),
    );
  }

  String _filterLabel(InboxFilter filter) {
    return switch (filter) {
      InboxFilter.all => 'All',
      InboxFilter.readyToPay => 'Ready to pay',
      InboxFilter.whatsapp => 'WhatsApp',
      InboxFilter.instagram => 'Instagram',
    };
  }
}

class _ReadyStrip extends StatelessWidget {
  const _ReadyStrip({required this.controller});

  final InboxController controller;

  @override
  Widget build(BuildContext context) {
    final count = controller.countFor(InboxFilter.readyToPay);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.margin,
        0,
        AppSpacing.margin,
        AppSpacing.md,
      ),
      child: AppCard(
        color: context.palette.graphite,
        flat: true,
        padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
        onTap: () => controller.selectFilter(InboxFilter.readyToPay),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Eyebrow(
                    '$count ready to pay',
                    color: context.palette.onPrimaryContainer,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatNaira(controller.readyValue),
                    style: AppTypography.headlineMd.copyWith(
                      color: context.palette.onPrimary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_rounded,
              color: context.palette.onPrimary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class _ConversationRow extends StatelessWidget {
  const _ConversationRow({required this.item});

  final Conversation item;

  @override
  Widget build(BuildContext context) {
    final unread = item.unread > 0;

    return InkWell(
      onTap: () => Get.toNamed(
        InboxRoutes.chat,
        arguments: ChatPageArgs(conversationId: item.id),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.margin,
          vertical: 14,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppAvatar(
              initials: item.initials,
              size: 52,
              channel: appChannel(item.channel),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bodyLg.copyWith(
                            fontWeight: unread
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        item.timeLabel,
                        style: AppTypography.bodySm.copyWith(
                          color: context.palette.outline,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.snippet,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bodyMd.copyWith(
                            color: unread
                                ? context.palette.onSurface
                                : context.palette.outline,
                          ),
                        ),
                      ),
                      if (unread) ...[
                        const SizedBox(width: AppSpacing.sm),
                        Container(
                          constraints: const BoxConstraints(minWidth: 20),
                          height: 20,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: context.palette.graphite,
                            borderRadius: AppRadius.borderFull,
                          ),
                          child: Text(
                            '${item.unread}',
                            style: AppTypography.labelSm.copyWith(
                              color: context.palette.onPrimary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (item.intent != null) ...[
                    const SizedBox(height: 8),
                    intentChip(item.intent!),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
