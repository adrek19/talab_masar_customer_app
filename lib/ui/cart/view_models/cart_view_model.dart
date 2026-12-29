import 'package:flutter/foundation.dart';

import '../../../core/command/command.dart';
import '../../../core/result/result.dart';
import '../../../data/models/cart_item.dart';
import '../../../data/models/order.dart';
import '../../../data/repositories/cart_repository.dart';
import '../../../data/repositories/order_repository.dart';

/// يوحّد قراءة السلة (من [CartRepository]) وتنفيذ الدفع (عبر
/// [OrderRepository]) في مكان واحد تعتمد عليه شاشتا السلة والدفع.
class CartViewModel extends ChangeNotifier {
  CartViewModel(this._cartRepository, this._orderRepository) {
    _cartRepository.addListener(notifyListeners);
    placeOrder = Command1<Order, String>(_placeOrder);
  }

  final CartRepository _cartRepository;
  final OrderRepository _orderRepository;

  late final Command1<Order, String> placeOrder;

  Cart get cart => _cartRepository.cart;

  void updateQuantity(String productId, int quantity) =>
      _cartRepository.updateQuantity(productId, quantity);

  void removeProduct(String productId) =>
      _cartRepository.removeProduct(productId);

  Future<Result<Order>> _placeOrder(String addressId) async {
    final result = await _orderRepository.placeOrder(
      cart: cart,
      addressId: addressId,
    );
    if (result case Ok<Order>()) {
      _cartRepository.clear();
    }
    return result;
  }

  @override
  void dispose() {
    _cartRepository.removeListener(notifyListeners);
    super.dispose();
  }
}
