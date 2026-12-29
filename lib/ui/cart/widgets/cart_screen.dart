import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../core/providers.dart';
import '../../../core/result/result.dart';
import '../../../core/router/app_router.dart';
import '../../../l10n/app_localizations.dart';
import '../../shared/widgets/product_image.dart';
import '../view_models/cart_view_model.dart';

/// عنوان تجريبي ثابت، ريثما تُبنى شاشة اختيار العناوين الفعلية. يكفي
/// لإثبات أن تدفق الدفع والتأكيد يعمل فعلياً من البداية للنهاية.
const _demoAddressId = 'demo-address-1';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  static final _currency = NumberFormat.currency(locale: 'ar_SA', symbol: 'ر.س', decimalDigits: 2);

  Future<void> _checkout(CartViewModel viewModel) async {
    final l10n = AppLocalizations.of(context)!;
    if (!ref.read(authRepositoryProvider).isSignedIn) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.cartSignInRequired)));
      await context.push(AppRoute.login);
      return;
    }
    await viewModel.placeOrder.execute(_demoAddressId);
    if (!mounted) {
      return;
    }
    final result = viewModel.placeOrder.lastResult;
    switch (result) {
      case Ok():
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.cartOrderPlaced)));
        // الكتالوج أسفل «طلباتي» في المكدس، ليبقى زر الرجوع متاحاً.
        final router = GoRouter.of(context);
        router.go(AppRoute.catalog);
        router.push(AppRoute.orders);
      case Error(:final error):
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(error.toString())));
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewModel = ref.watch(cartViewModelProvider);
    final cart = viewModel.cart;
    final isPlacingOrder = viewModel.placeOrder.isRunning;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.cartTitle)),
      body: cart.isEmpty
          ? Center(child: Text(l10n.cartEmpty))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final item in cart.items)
                  ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox.square(
                        dimension: 52,
                        child: ProductImage(product: item.product),
                      ),
                    ),
                    title: Text(item.product.nameAr),
                    subtitle: Text('${item.quantity} × ${_currency.format(item.product.salePrice)}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: () => viewModel.updateQuantity(
                            item.product.id,
                            item.quantity - 1,
                          ),
                        ),
                        Text('${item.quantity}'),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () => viewModel.updateQuantity(
                            item.product.id,
                            item.quantity + 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                const Divider(),
                _summaryRow(l10n.cartSubtotal, cart.subtotal),
                _summaryRow(l10n.cartDelivery, cart.deliveryFee0),
                _summaryRow(l10n.cartVat, cart.vatAmount),
                _summaryRow(l10n.cartTotal, cart.total, bold: true),
              ],
            ),
      bottomNavigationBar: cart.isEmpty
          ? null
          : Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: isPlacingOrder ? null : () => _checkout(viewModel),
                child: isPlacingOrder
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.cartCheckout(_currency.format(cart.total))),
              ),
            ),
    );
  }

  Widget _summaryRow(String label, double value, {bool bold = false}) {
    final style = TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(_currency.format(value), style: style),
        ],
      ),
    );
  }
}
