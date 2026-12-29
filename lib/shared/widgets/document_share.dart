import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'app_bottom_sheet.dart';
import 'app_button.dart';
import 'list_row.dart';

/// Turns a [DocumentFrame] into a PNG or PDF and hands it to the OS.
class DocumentShare {
  const DocumentShare({required this.captureKey, required this.fileStem});

  final GlobalKey captureKey;

  /// File name without extension, e.g. "receipt-VR-8492".
  final String fileStem;

  static const _pixelRatio = 3.0;

  /// Renders the frame on a champagne ground so shadows and notches read
  /// in any chat app, including ones that show transparency as black.
  Future<Uint8List?> png() async {
    final boundary =
        captureKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;

    final raw = await boundary.toImage(pixelRatio: _pixelRatio);
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final bounds = Rect.fromLTWH(
      0,
      0,
      raw.width.toDouble(),
      raw.height.toDouble(),
    );
    canvas.drawRect(bounds, Paint()..color = AppColors.champagne);
    canvas.drawImage(raw, Offset.zero, Paint());
    final flat = await recorder.endRecording().toImage(raw.width, raw.height);
    final data = await flat.toByteData(format: ui.ImageByteFormat.png);
    raw.dispose();
    flat.dispose();
    return data?.buffer.asUint8List();
  }

  /// One-page PDF sized to the document image.
  Future<Uint8List?> pdf() async {
    final image = await png();
    if (image == null) return null;

    final decoded = await decodeImageFromList(image);
    final width = decoded.width / _pixelRatio;
    final height = decoded.height / _pixelRatio;
    decoded.dispose();

    final doc = pw.Document(title: fileStem);
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat(width, height),
        margin: pw.EdgeInsets.zero,
        build: (_) => pw.Image(pw.MemoryImage(image), fit: pw.BoxFit.contain),
      ),
    );
    return doc.save();
  }

  Future<void> shareImage(BuildContext context, {String? text}) async {
    final bytes = await png();
    if (!context.mounted) return;
    if (bytes == null) return _failed(context);
    await _shareFile(
      context,
      bytes: bytes,
      name: '$fileStem.png',
      mimeType: 'image/png',
      text: text,
    );
  }

  Future<void> sharePdf(BuildContext context) async {
    final bytes = await pdf();
    if (!context.mounted) return;
    if (bytes == null) return _failed(context);
    await _shareFile(
      context,
      bytes: bytes,
      name: '$fileStem.pdf',
      mimeType: 'application/pdf',
    );
  }

  static Future<void> copy(
    BuildContext context,
    String text, {
    String message = 'Copied',
  }) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  Future<void> _shareFile(
    BuildContext context, {
    required Uint8List bytes,
    required String name,
    required String mimeType,
    String? text,
  }) {
    return SharePlus.instance.share(
      ShareParams(
        files: [XFile.fromData(bytes, mimeType: mimeType, name: name)],
        fileNameOverrides: [name],
        text: text,
        sharePositionOrigin: _origin(context),
      ),
    );
  }

  /// Anchor for the iPad share popover.
  static Rect? _origin(BuildContext context) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  void _failed(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Couldn't prepare the file"),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

class ShareOption {
  const ShareOption({
    required this.label,
    required this.icon,
    required this.onTap,
    this.color,
    this.iconColor,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;
  final Color? iconColor;
}

/// Bottom sheet with a row of share targets and Cancel.
abstract final class DocumentShareSheet {
  static Future<void> show(
    BuildContext context, {
    required String title,
    String? subtitle,
    required List<ShareOption> options,
  }) {
    return AppBottomSheet.show<void>(
      context: context,
      title: title,
      builder: (sheetContext) {
        void pick(ShareOption option) {
          Navigator.of(sheetContext).pop();
          option.onTap();
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (subtitle != null) ...[
              Transform.translate(
                offset: const Offset(0, -AppSpacing.md),
                child: Text(
                  subtitle,
                  style: AppTypography.bodyMd.copyWith(
                    color: sheetContext.palette.outline,
                  ),
                ),
              ),
            ],
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final option in options)
                  Expanded(
                    child: _ShareTile(
                      option: option,
                      onTap: () => pick(option),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'Cancel',
              variant: AppButtonVariant.secondary,
              expand: true,
              onPressed: () => Navigator.of(sheetContext).pop(),
            ),
          ],
        );
      },
    );
  }
}

class _ShareTile extends StatelessWidget {
  const _ShareTile({required this.option, required this.onTap});

  final ShareOption option;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: option.label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.borderFull,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              IconPebble(
                icon: option.icon,
                size: 56,
                color: option.color ?? context.palette.surfaceContainerLowest,
                iconColor: option.iconColor,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                option.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.labelMd,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// WhatsApp-family green dark enough for a white icon (3.4:1).
const shareGreen = Color(0xFF1E9E52);
