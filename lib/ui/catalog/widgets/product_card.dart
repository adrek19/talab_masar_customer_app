import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../data/models/product.dart';
import '../../../l10n/app_localizations.dart';
import '../../shared/widgets/product_image.dart';
import 'catalog_screen.dart';

/// ارتفاع البطاقة في شبكة الكتالوج.
const productCardHeight = 290.0;

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onAdd});

  final Product product;
  final OnAddToCart onAdd;

  static final _currency = NumberFormat.currency(locale: 'ar_SA', symbol: 'ر.س', decimalDigits: 2);

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // الصورة تأخذ ما يتبقى، فلا يخرج السعر وزر الإضافة من البطاقة.
          Expanded(
            child: ProductImage(product: product),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.nameAr,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${_currency.format(product.salePrice)} / ${product.unit}',
                        style: TextStyle(color: Theme.of(context).colorScheme.primary),
                      ),
                    ),
                    IconButton.filled(
                      iconSize: 18,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                      onPressed: product.isInStock ? () => onAdd(product) : null,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
                if (!product.isInStock)
                  Text(
                    AppLocalizations.of(context)!.productOutOfStock,
                    style: const TextStyle(fontSize: 11, color: Colors.red),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
