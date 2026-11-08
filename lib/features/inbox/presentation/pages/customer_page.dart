import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/utilities/money.dart';
import 'package:verdaunt_app/features/inbox/data/crm_local_data.dart';
import 'package:verdaunt_app/features/inbox/domain/customer_profile.dart';
import 'package:verdaunt_app/features/inbox/presentation/widgets/inbox_marks.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Customer profile. Argument is the conversation id.
class CustomerPage extends StatelessWidget {
  const CustomerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;
    final conversation = CrmLocalData.find(args is String ? args : 'blessing');
    final profile = conversation.profile;
    final spent = profile.orders.fold<int>(0, (sum, o) => sum + o.amount);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: AppSpacing.xl),
          children: [
            const ScreenHeader(),
            const SizedBox(height: AppSpacing.md),
            Center(
              child: AppAvatar(
                initials: conversation.initials,
                size: 88,
                channel: appChannel(conversation.channel),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              profile.name,
              textAlign: TextAlign.center,
              style: AppTypography.headlineMd,
            ),
            if (profile.phone.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                profile.phone,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMd.copyWith(
                  color: context.palette.outline,
                ),
              ),
            ],
            if (profile.tier.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Center(
                child: StatusChip(
                  label: '${profile.tier} customer',
                  tone: ChipTone.dark,
                  icon: Icons.star_rounded,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.margin,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppCard(
                    child: Row(
                      children: [
                        _Stat(label: 'Spent', value: formatNaira(spent)),
                        _Stat(
                          label: 'Orders',
                          value: '${profile.orders.length}',
                        ),
                        _Stat(
                          label: 'Points',
                          value: formatThousands(profile.points),
                        ),
                      ],
                    ),
                  ),
                  if (profile.address.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.gutterSm),
                    AppCard(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: ListRow(
                        leading: const IconPebble(
                          icon: Icons.location_on_outlined,
                        ),
                        title: profile.address,
                        subtitle: 'Delivery address',
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  const SectionHeader(title: 'Orders'),
                  const SizedBox(height: AppSpacing.gutterSm),
                  AppCard(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: profile.orders.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.all(AppSpacing.lg),
                            child: Text(
                              'No orders yet',
                              style: AppTypography.bodyMd.copyWith(
                                color: context.palette.outline,
                              ),
                            ),
                          )
                        : Column(
                            children: [
                              for (final order in profile.orders)
                                _OrderRow(order: order),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: AppTypography.headlineSm.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Eyebrow(label),
        ],
      ),
    );
  }
}

class _OrderRow extends StatelessWidget {
  const _OrderRow({required this.order});

  final CustomerOrder order;

  @override
  Widget build(BuildContext context) {
    final paid = order.paymentTag == 'Paid';
    return ListRow(
      leading: const IconPebble(icon: Icons.shopping_bag_outlined),
      title: order.title,
      subtitle: order.whenLabel,
      trailingWidget: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            formatNaira(order.amount),
            style: AppTypography.bodyLg.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          StatusChip(
            label: order.paymentTag,
            tone: paid ? ChipTone.positive : ChipTone.warning,
          ),
        ],
      ),
    );
  }
}
