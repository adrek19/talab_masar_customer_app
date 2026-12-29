import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/product.dart';
import 'product_glyph.dart';

/// صورة الصنف حسب الأولوية: رابط الصورة من القاعدة (image_url)، ثم الصورة
/// المرفقة مع التطبيق باسم رمز الصنف، ثم أيقونة حسب نوعه.
///
/// لإضافة صورة مرفقة: assets/images/products/{sku بأحرف صغيرة}.png
class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final url = product.imageUrl;
    if (url == null || url.isEmpty) {
      return _bundled();
    }
    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      errorWidget: (_, _, _) => _bundled(),
    );
  }

  Widget _bundled() => Image.asset(
        'assets/images/products/${product.sku.toLowerCase()}.png',
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) {
          final glyph = ProductGlyph.of(product);
          return ColoredBox(
            color: glyph.background,
            child: Icon(glyph.icon, size: 32, color: AppColors.navy),
          );
        },
      );
}
