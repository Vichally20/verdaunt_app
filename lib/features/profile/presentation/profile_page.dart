import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/shell/main_shell.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/core/theme/theme_controller.dart';
import 'package:verdaunt_app/features/profile/presentation/profile_controller.dart';
import 'package:verdaunt_app/shared/shared.dart';

class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.only(bottom: shellDockClearance),
        children: [
          const PageTitle(title: 'Profile'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.margin),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _IdentityCard(controller: controller),
                const SizedBox(height: AppSpacing.gutterSm),
                _CreditCard(controller: controller),
                const _Group(title: 'Business'),
                AppCard(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      const _NavRow(
                        icon: Icons.storefront_outlined,
                        title: 'Business details',
                      ),
                      _NavRow(
                        icon: Icons.chat_bubble_outline_rounded,
                        title: 'WhatsApp',
                        value: controller.phone,
                      ),
                      _NavRow(
                        icon: Icons.account_balance_outlined,
                        title: 'Payout',
                        value: controller.payoutLabel,
                      ),
                    ],
                  ),
                ),
                const _Group(title: 'Automation'),
                AppCard(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      _ToggleRow(
                        icon: Icons.auto_awesome_outlined,
                        title: 'Tag buyer intent',
                        value: controller.intentTagging,
                      ),
                      _ToggleRow(
                        icon: Icons.schedule_rounded,
                        title: 'Slow reply alerts',
                        value: controller.replyAlerts,
                      ),
                      _ToggleRow(
                        icon: Icons.document_scanner_outlined,
                        title: 'Log voice & receipts',
                        value: controller.autoLogging,
                      ),
                    ],
                  ),
                ),
                const _Group(title: 'Appearance'),
                const _ThemePicker(),
                const _Group(title: 'Preferences'),
                const AppCard(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      _NavRow(
                        icon: Icons.currency_exchange_rounded,
                        title: 'Currency',
                        value: 'NGN',
                      ),
                      _NavRow(
                        icon: Icons.fingerprint_rounded,
                        title: 'Security',
                        value: 'Face ID',
                      ),
                      _NavRow(
                        icon: Icons.support_agent_rounded,
                        title: 'Support',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Center(
                  child: TextButton(
                    onPressed: controller.signOut,
                    style: TextButton.styleFrom(
                      foregroundColor: context.palette.expense,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                    ),
                    child: Text(
                      'Sign out',
                      style: AppTypography.labelLg.copyWith(
                        color: context.palette.expense,
                      ),
                    ),
                  ),
                ),
                Text(
                  'Verdaunt 3.4.12',
                  textAlign: TextAlign.center,
                  style: AppTypography.bodySm.copyWith(
                    color: context.palette.outline,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IdentityCard extends StatelessWidget {
  const _IdentityCard({required this.controller});

  final ProfileController controller;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          AppAvatar(initials: controller.initials, size: 60, dark: true),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        controller.storeName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.headlineSm,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      Icons.verified_rounded,
                      size: 16,
                      color: context.palette.income,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  controller.email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyMd.copyWith(
                    color: context.palette.outline,
                  ),
                ),
              ],
            ),
          ),
          const StatusChip(label: 'Pro', tone: ChipTone.dark),
        ],
      ),
    );
  }
}

class _CreditCard extends StatelessWidget {
  const _CreditCard({required this.controller});

  final ProfileController controller;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: context.palette.graphite,
      flat: true,
      padding: const EdgeInsets.fromLTRB(24, 22, 20, 22),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Eyebrow(
                  'Store credit',
                  color: context.palette.onPrimaryContainer,
                ),
                const SizedBox(height: AppSpacing.sm),
                AmountText(
                  controller.creditAvailable,
                  size: 30,
                  color: context.palette.onPrimary,
                ),
              ],
            ),
          ),
          Material(
            color: context.palette.surfaceContainerLowest,
            shape: const StadiumBorder(),
            child: InkWell(
              customBorder: const StadiumBorder(),
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                child: Text(
                  'Draw',
                  style: AppTypography.labelLg.copyWith(
                    color: context.palette.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        4,
        AppSpacing.xl,
        4,
        AppSpacing.gutterSm,
      ),
      child: Eyebrow(title),
    );
  }
}

class _NavRow extends StatelessWidget {
  const _NavRow({required this.icon, required this.title, this.value});

  final IconData icon;
  final String title;
  final String? value;

  @override
  Widget build(BuildContext context) {
    return ListRow(
      onTap: () {},
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      leading: IconPebble(icon: icon, size: 40),
      title: title,
      trailingWidget: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null)
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 150),
              child: Text(
                value!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodyMd.copyWith(
                  color: context.palette.outline,
                ),
              ),
            ),
          const SizedBox(width: 4),
          Icon(Icons.chevron_right_rounded, color: context.palette.outline),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final RxBool value;

  @override
  Widget build(BuildContext context) {
    return ListRow(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      leading: IconPebble(icon: icon, size: 40),
      title: title,
      trailingWidget: Obx(
        () => AppSwitch(
          value: value.value,
          onChanged: (next) => value.value = next,
        ),
      ),
    );
  }
}

/// System / Light / Dark, as a pill segmented control.
class _ThemePicker extends StatelessWidget {
  const _ThemePicker();

  static const _options = [
    (ThemeMode.system, 'System', Icons.brightness_auto_outlined),
    (ThemeMode.light, 'Light', Icons.light_mode_outlined),
    (ThemeMode.dark, 'Dark', Icons.dark_mode_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<ThemeController>();
    final palette = context.palette;

    return AppCard(
      padding: const EdgeInsets.all(6),
      child: Obx(
        () => Row(
          children: [
            for (final (mode, label, icon) in _options)
              Expanded(
                child: Semantics(
                  selected: theme.mode.value == mode,
                  button: true,
                  child: InkWell(
                    onTap: () => theme.setMode(mode),
                    customBorder: const StadiumBorder(),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 44,
                      decoration: BoxDecoration(
                        color: theme.mode.value == mode
                            ? palette.graphite
                            : Colors.transparent,
                        borderRadius: AppRadius.borderFull,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            icon,
                            size: 16,
                            color: theme.mode.value == mode
                                ? palette.onPrimary
                                : palette.outline,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            label,
                            style: AppTypography.labelLg.copyWith(
                              color: theme.mode.value == mode
                                  ? palette.onPrimary
                                  : palette.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
