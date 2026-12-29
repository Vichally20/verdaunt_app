import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:verdaunt_app/core/routes/modules/inbox_routes.dart';
import 'package:verdaunt_app/core/theme/theme.dart';
import 'package:verdaunt_app/features/inbox/data/crm_local_data.dart';
import 'package:verdaunt_app/features/inbox/domain/chat_product.dart';
import 'package:verdaunt_app/features/inbox/presentation/pages/chat_page_args.dart';
import 'package:verdaunt_app/features/products/data/products_local_datasource.dart';
import 'package:verdaunt_app/features/products/domain/product.dart';
import 'package:verdaunt_app/features/products/presentation/controller/products_controller.dart';
import 'package:verdaunt_app/features/products/presentation/widgets/product_widgets.dart';
import 'package:verdaunt_app/shared/shared.dart';

/// Shareable product card on the brand backdrop. Route argument: product id.
class ProductSharePage extends StatefulWidget {
  const ProductSharePage({super.key, this.productId});

  final String? productId;

  @override
  State<ProductSharePage> createState() => _ProductSharePageState();
}

class _ProductSharePageState extends State<ProductSharePage> {
  final _captureKey = GlobalKey();
  late final Product? _product = ProductsController.to.find(
    widget.productId ?? Get.arguments as String,
  );

  late final _share = DocumentShare(
    captureKey: _captureKey,
    fileStem: 'product-${_product?.id ?? 'card'}',
  );

  String get _link => ProductsLocalDatasource.linkFor(_product!);

  String get _text =>
      _product!.shareText(ProductsLocalDatasource.businessName, _link);

  Future<void> _sendInChat() async {
    final product = _product!;
    final conversationId = await _pickConversation(context);
    if (conversationId == null) return;
    Get.toNamed(
      InboxRoutes.chat,
      arguments: ChatPageArgs(
        conversationId: conversationId,
        product: chatCardFor(product),
      ),
    );
  }

  void _openShareSheet() {
    DocumentShareSheet.show(
      context,
      title: 'Share product',
      options: [
        ShareOption(
          label: 'In chat',
          icon: Icons.mark_chat_read_outlined,
          color: context.palette.graphite,
          iconColor: context.palette.onPrimary,
          onTap: _sendInChat,
        ),
        ShareOption(
          label: 'WhatsApp',
          icon: Icons.chat_bubble_outline_rounded,
          color: shareGreen,
          iconColor: Colors.white,
          onTap: () => _share.shareImage(context, text: _text),
        ),
        ShareOption(
          label: 'Copy link',
          icon: Icons.link_rounded,
          onTap: () =>
              DocumentShare.copy(context, _link, message: 'Link copied'),
        ),
        ShareOption(
          label: 'Image',
          icon: Icons.image_outlined,
          onTap: () => _share.shareImage(context),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = _product;

    return Scaffold(
      backgroundColor: context.palette.background,
      body: BrandBackdrop(
        child: SafeArea(
          child: Column(
            children: [
              const ScreenHeader(title: 'Share product'),
              Expanded(
                child: product == null
                    ? const Center(child: Text('Product not found'))
                    : SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: DocumentFrame.outerInset,
                          vertical: AppSpacing.sm,
                        ),
                        child: DocumentFrame(
                          captureKey: _captureKey,
                          child: _ProductCard(product: product),
                        ),
                      ),
              ),
              if (product != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.margin,
                    AppSpacing.sm,
                    AppSpacing.margin,
                    AppSpacing.md,
                  ),
                  child: DocumentActionBar(
                    secondary: CopyPill(
                      label: 'Copy link',
                      icon: Icons.link_rounded,
                      large: true,
                      onCopy: () =>
                          Clipboard.setData(ClipboardData(text: _link)),
                    ),
                    primary: AppButton(
                      label: 'Share product',
                      icon: Icons.ios_share_rounded,
                      expand: true,
                      onPressed: _openShareSheet,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// What a product looks like when sent into a chat.
ChatProductCard chatCardFor(Product product) => ChatProductCard(
  productId: product.id,
  name: product.name,
  priceLabel: product.priceLabel,
  detail: product.hasVariants
      ? '${product.optionsSummary} · ${product.stockLabel}'
      : product.stockLabel,
);

/// Recent chats to send a product into. Returns the conversation id.
Future<String?> _pickConversation(BuildContext context) {
  final conversations = CrmLocalData.conversations;
  return AppBottomSheet.show<String>(
    context: context,
    title: 'Send to',
    builder: (sheetContext) => ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.55,
      ),
      child: AppCard(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: ListView(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          children: [
            for (final c in conversations)
              ListRow(
                leading: AppAvatar(initials: c.initials),
                title: c.name,
                subtitle: c.snippet,
                onTap: () => Navigator.of(sheetContext).pop(c.id),
              ),
          ],
        ),
      ),
    ),
  );
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final inStock = product.level != StockLevel.out;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(28),
        boxShadow: AppShadows.floating,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 200,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ProductThumb(
                    product: product,
                    size: null,
                    radius: 0,
                    iconSize: 64,
                  ),
                  Positioned(
                    top: 14,
                    left: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: palette.surfaceContainerLowest,
                        borderRadius: AppRadius.borderFull,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: inStock ? palette.income : palette.expense,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            inStock ? 'In stock' : 'Sold out',
                            style: AppTypography.labelMd.copyWith(
                              fontWeight: FontWeight.w600,
                              color: inStock ? palette.income : palette.expense,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: AppTypography.headlineMd),
                  const SizedBox(height: 4),
                  Text(
                    product.priceLabel,
                    style: AppTypography.displayLg.copyWith(
                      fontSize: 32,
                      height: 40 / 32,
                      letterSpacing: -0.8,
                    ),
                  ),
                  for (final option in product.options) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        SizedBox(
                          width: 64,
                          child: Text(
                            '${option.name}s',
                            style: AppTypography.bodyMd.copyWith(
                              color: palette.outline,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            option.values.join(' · '),
                            style: AppTypography.bodyMd.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.margin),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: palette.surfaceContainer),
                ),
              ),
              child: Row(
                children: [
                  const AppAvatar(initials: 'JA', size: 32, dark: true),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ProductsLocalDatasource.businessName,
                          style: AppTypography.bodyMd.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Reply to order',
                          style: AppTypography.bodySm.copyWith(
                            color: palette.outline,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'verdaunt',
                    style: AppTypography.bodySm.copyWith(
                      fontFamily: AppTypography.fontFamilyDisplay,
                      fontWeight: FontWeight.w600,
                      color: palette.outline,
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
