import 'package:flutter/material.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

enum AppChannel { whatsapp, instagram }

class ChannelBadge extends StatelessWidget {
  const ChannelBadge({
    super.key,
    required this.channel,
    this.size = 16,
    this.ringColor,
  });

  final AppChannel channel;
  final double size;
  final Color? ringColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: channel == AppChannel.whatsapp ? AppColors.whatsapp : null,
        gradient: channel == AppChannel.instagram
            ? const LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [
                  AppColors.instagramAmber,
                  AppColors.instagramRose,
                  AppColors.instagramViolet,
                ],
              )
            : null,
        border: Border.all(
          color: ringColor ?? context.palette.surfaceContainerLowest,
          width: 2,
        ),
      ),
    );
  }
}
