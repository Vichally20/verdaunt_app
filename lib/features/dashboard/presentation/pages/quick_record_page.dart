import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/dashboard/domain/quick_record_args.dart';
import 'package:verdaunt_app/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Records a sale on a keypad. Voice and scan open the same pad for now.
class QuickRecordPage extends StatefulWidget {
  const QuickRecordPage({super.key});

  @override
  State<QuickRecordPage> createState() => _QuickRecordPageState();
}

class _QuickRecordPageState extends State<QuickRecordPage> {
  late final QuickRecordKind kind;
  final _customerController = TextEditingController();
  String _digits = '0';
  bool _error = false;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    kind = args is QuickRecordArgs ? args.kind : QuickRecordKind.manual;
  }

  @override
  void dispose() {
    _customerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final amount = int.tryParse(_digits) ?? 0;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(title: _title),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.margin,
                ),
                child: Column(
                  children: [
                    const Spacer(),
                    Center(
                      child: AmountText(
                        amount,
                        size: 56,
                        color: _error
                            ? context.palette.expense
                            : context.palette.onSurface,
                      ),
                    ),
                    if (kind != QuickRecordKind.manual) ...[
                      const SizedBox(height: AppSpacing.md),
                      StatusChip(
                        label: kind == QuickRecordKind.voice
                            ? 'Voice capture soon'
                            : 'Receipt scan soon',
                        icon: Icons.auto_awesome_outlined,
                      ),
                    ],
                    const Spacer(),
                    AppTextField(
                      hint: 'Customer name (optional)',
                      controller: _customerController,
                      textCapitalization: TextCapitalization.words,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    _Keypad(onKey: _onKey),
                    const SizedBox(height: AppSpacing.lg),
                    AppButton(label: 'Save', expand: true, onPressed: _save),
                    const SizedBox(height: AppSpacing.md),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String get _title {
    return switch (kind) {
      QuickRecordKind.voice => 'Voice sale',
      QuickRecordKind.snap => 'Scan receipt',
      QuickRecordKind.manual => 'New sale',
    };
  }

  void _onKey(String key) {
    setState(() {
      _error = false;
      if (key == '⌫') {
        _digits = _digits.length <= 1
            ? '0'
            : _digits.substring(0, _digits.length - 1);
      } else if (key == '000') {
        if (_digits != '0' && _digits.length <= 6) _digits = '${_digits}000';
      } else if (_digits == '0') {
        _digits = key;
      } else if (_digits.length < 9) {
        _digits = '$_digits$key';
      }
    });
  }

  void _save() {
    final amount = int.tryParse(_digits) ?? 0;
    if (amount <= 0) {
      setState(() => _error = true);
      return;
    }
    Get.find<DashboardController>().addRecord(
      kind: kind,
      title: _customerController.text,
      detail: '',
      amount: amount,
    );
    Get.back();
  }
}

class _Keypad extends StatelessWidget {
  const _Keypad({required this.onKey});

  final ValueChanged<String> onKey;

  static const _rows = [
    ['1', '2', '3'],
    ['4', '5', '6'],
    ['7', '8', '9'],
    ['000', '0', '⌫'],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final row in _rows)
          Row(
            children: [
              for (final key in row)
                Expanded(
                  child: InkWell(
                    onTap: () => onKey(key),
                    customBorder: const StadiumBorder(),
                    child: SizedBox(
                      height: 60,
                      child: Center(
                        child: key == '⌫'
                            ? const Icon(
                                Icons.backspace_outlined,
                                size: 22,
                                semanticLabel: 'Delete',
                              )
                            : Text(
                                key,
                                style: AppTypography.headlineMd.copyWith(
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
