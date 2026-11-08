import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:verdaunt_app/core/theme/theme.dart';

/// Label above a soft white pod. Prefix and suffix sit inside the pod.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.keyboardType,
    this.obscure = false,
    this.prefix,
    this.suffix,
    this.onChanged,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.large = false,
  });

  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscure;
  final Widget? prefix;
  final Widget? suffix;
  final ValueChanged<String>? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;

  /// Larger figure-style input, for phone and account numbers.
  final bool large;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = widget.large
        ? AppTypography.headlineMd.copyWith(
            fontWeight: FontWeight.w400,
            letterSpacing: 1,
          )
        : AppTypography.bodyLg;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              widget.label!,
              style: AppTypography.labelLg.copyWith(
                color: context.palette.outline,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            color: context.palette.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _focus.hasFocus
                  ? context.palette.inputFocus
                  : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              ?widget.prefix,
              Expanded(
                child: TextField(
                  focusNode: _focus,
                  controller: widget.controller,
                  keyboardType: widget.keyboardType,
                  obscureText: widget.obscure,
                  onChanged: widget.onChanged,
                  inputFormatters: widget.inputFormatters,
                  textCapitalization: widget.textCapitalization,
                  cursorColor: context.palette.graphite,
                  style: textStyle,
                  decoration: InputDecoration(
                    hintText: widget.hint,
                    hintStyle: textStyle.copyWith(
                      color: context.palette.outlineVariant,
                    ),
                    filled: false,
                    isDense: true,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.fromLTRB(
                      widget.prefix == null ? 20 : 0,
                      widget.large ? 20 : 18,
                      widget.suffix == null ? 20 : 0,
                      widget.large ? 20 : 18,
                    ),
                  ),
                ),
              ),
              ?widget.suffix,
            ],
          ),
        ),
      ],
    );
  }
}
