import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/shared/shared.dart';

const int onboardingStepCount = 3;

/// Setup step layout: back + progress, headline, body, pinned actions.
class OnboardingScaffold extends StatelessWidget {
  const OnboardingScaffold({
    super.key,
    required this.title,
    required this.children,
    required this.primaryLabel,
    required this.onPrimary,
    this.step,
    this.subtitle,
    this.secondaryLabel,
    this.onSecondary,
    this.showBack = true,
  });

  /// 1-based setup step. Null hides the progress bar.
  final int? step;
  final String title;
  final String? subtitle;
  final List<Widget> children;
  final String primaryLabel;
  final VoidCallback? onPrimary;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.margin,
                AppSpacing.sm,
                AppSpacing.margin,
                0,
              ),
              child: SizedBox(
                height: 44,
                child: Row(
                  children: [
                    if (showBack)
                      AppIconButton(
                        icon: Icons.arrow_back,
                        tooltip: 'Back',
                        onPressed: Get.back,
                      )
                    else
                      const SizedBox(width: 44),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: step == null
                          ? const SizedBox.shrink()
                          : StepProgress(step: step!),
                    ),
                    const SizedBox(width: AppSpacing.md + 44),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.margin,
                  AppSpacing.xl,
                  AppSpacing.margin,
                  AppSpacing.lg,
                ),
                children: [
                  if (step != null) ...[
                    Eyebrow('Step $step of $onboardingStepCount'),
                    const SizedBox(height: AppSpacing.gutterSm),
                  ],
                  Text(title, style: AppTypography.headlineLg),
                  if (subtitle != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      subtitle!,
                      style: AppTypography.bodyLg.copyWith(
                        color: context.palette.outline,
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  ...children,
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.margin,
                AppSpacing.sm,
                AppSpacing.margin,
                AppSpacing.md,
              ),
              child: Column(
                children: [
                  AppButton(
                    label: primaryLabel,
                    expand: true,
                    onPressed: onPrimary,
                  ),
                  if (secondaryLabel != null) ...[
                    const SizedBox(height: 4),
                    AppTextLink(label: secondaryLabel!, onTap: onSecondary),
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

class StepProgress extends StatelessWidget {
  const StepProgress({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 1; i <= onboardingStepCount; i++) ...[
          if (i > 1) const SizedBox(width: 6),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 4,
              decoration: BoxDecoration(
                color: i <= step
                    ? context.palette.graphite
                    : context.palette.surfaceContainerHigh,
                borderRadius: AppRadius.borderFull,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class VerdauntWordmark extends StatelessWidget {
  const VerdauntWordmark({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'VERDAUNT',
      style: AppTypography.headlineSm.copyWith(letterSpacing: 4),
    );
  }
}

/// Single-select pill group that wraps onto new lines.
class ChoiceWrap extends StatelessWidget {
  const ChoiceWrap({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final option in options)
          Material(
            color: option == selected
                ? context.palette.graphite
                : context.palette.surfaceContainerLowest,
            shape: const StadiumBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => onSelected(option),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 11,
                ),
                child: Text(
                  option,
                  style: AppTypography.labelLg.copyWith(
                    color: option == selected
                        ? context.palette.onPrimary
                        : context.palette.onSurface,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class FieldCaption extends StatelessWidget {
  const FieldCaption(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(
        text,
        style: AppTypography.labelLg.copyWith(color: context.palette.outline),
      ),
    );
  }
}

/// Radio-style card; selected gets a graphite ring and check.
class SelectCard extends StatelessWidget {
  const SelectCard({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.icon,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: selected ? context.palette.graphite : Colors.transparent,
          width: 1.5,
        ),
        boxShadow: AppShadows.soft,
      ),
      child: Material(
        color: context.palette.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (icon != null)
                      IconPebble(
                        icon: icon!,
                        size: 36,
                        color: selected
                            ? context.palette.graphite
                            : context.palette.surfaceContainer,
                        iconColor: selected
                            ? context.palette.onPrimary
                            : context.palette.onSurface,
                      ),
                    const Spacer(),
                    Icon(
                      selected
                          ? Icons.check_circle_rounded
                          : Icons.circle_outlined,
                      size: 20,
                      color: selected
                          ? context.palette.graphite
                          : context.palette.outlineVariant,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyLg.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodySm.copyWith(
                      color: context.palette.outline,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Six code boxes over one hidden field.
class OtpBoxes extends StatelessWidget {
  const OtpBoxes({super.key, required this.controller, this.length = 6});

  final TextEditingController controller;
  final int length;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            final digits = value.text;
            return Row(
              children: [
                for (var i = 0; i < length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 0.82,
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: context.palette.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: i == digits.length
                                ? context.palette.graphite
                                : Colors.transparent,
                            width: 1.5,
                          ),
                          boxShadow: AppShadows.soft,
                        ),
                        child: Text(
                          i < digits.length ? digits[i] : '',
                          style: AppTypography.headlineMd,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              maxLength: length,
              showCursor: false,
              enableInteractiveSelection: false,
              decoration: const InputDecoration(
                counterText: '',
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Progress ring with the percentage in the middle.
class ProgressRing extends StatelessWidget {
  const ProgressRing({super.key, required this.value, this.size = 120});

  final double value;
  final double size;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: value),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      builder: (context, animated, _) {
        return SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _RingPainter(
              animated,
              track: context.palette.surfaceContainerHigh,
              fill: context.palette.graphite,
            ),
            child: Center(
              child: Text(
                '${(value * 100).round()}%',
                style: AppTypography.headlineLg.copyWith(
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value, {required this.track, required this.fill});

  final double value;
  final Color track;
  final Color fill;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 8.0;
    final rect = Offset.zero & size;
    final arc = rect.deflate(stroke / 2);
    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    final fillPaint = Paint()
      ..color = fill
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = stroke;
    canvas.drawArc(arc, 0, math.pi * 2, false, trackPaint);
    canvas.drawArc(arc, -math.pi / 2, math.pi * 2 * value, false, fillPaint);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.track != track || old.fill != fill;
}

/// Four-colour "G" for the Google sign-in button.
class GoogleMark extends StatelessWidget {
  const GoogleMark({super.key, this.size = 18});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _GooglePainter()),
    );
  }
}

class _GooglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.2;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    Paint p(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    const deg = math.pi / 180;
    // Angles run clockwise from 3 o'clock; the gap sits at the upper right.
    canvas.drawArc(
      rect,
      -35 * deg,
      -115 * deg,
      false,
      p(const Color(0xFFEA4335)),
    );
    canvas.drawArc(
      rect,
      -150 * deg,
      -60 * deg,
      false,
      p(const Color(0xFFFBBC05)),
    );
    canvas.drawArc(
      rect,
      150 * deg,
      -105 * deg,
      false,
      p(const Color(0xFF34A853)),
    );
    canvas.drawArc(
      rect,
      45 * deg,
      -45 * deg,
      false,
      p(const Color(0xFF4285F4)),
    );
    canvas.drawLine(
      Offset(size.width / 2, size.height / 2),
      Offset(size.width - stroke / 2, size.height / 2),
      p(const Color(0xFF4285F4)),
    );
  }

  @override
  bool shouldRepaint(_GooglePainter old) => false;
}
