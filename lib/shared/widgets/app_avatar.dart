import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

import 'channel_badge.dart';

/// Circular initials avatar with an optional channel mark.
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.initials,
    this.size = 44,
    this.channel,
    this.dark = false,
  });

  final String initials;
  final double size;
  final AppChannel? channel;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: dark
                  ? context.palette.graphite
                  : context.palette.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: Text(
              initials,
              style: AppTypography.labelLg.copyWith(
                fontFamily: AppTypography.fontFamilyDisplay,
                fontSize: size * 0.34,
                fontWeight: FontWeight.w600,
                color: dark
                    ? context.palette.onPrimary
                    : context.palette.onSurface,
              ),
            ),
          ),
          if (channel != null)
            Positioned(
              right: -1,
              bottom: -1,
              child: ChannelBadge(
                channel: channel!,
                size: (size * 0.34).clamp(12, 22),
              ),
            ),
        ],
      ),
    );
  }
}
