import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

/// السلة محلية (في الذاكرة) لا تحتاج Supabase: تتحول إلى طلب فعلي فقط
/// عند تأكيد الدفع عبر [OrderRepository.placeOrder]. ChangeNotifier هنا
/// يسمح لأي ViewModel (شاشة الكتالوج وشاشة السلة معاً) بالاستماع لنفس
/// الحالة دون تمرير يدوي بينهما.
class CartRepository extends ChangeNotifier {
  Cart _cart = Cart.empty;

  Cart get cart => _cart;

  void addProduct(Product product, {int quantity = 1, bool wantsInstallation = false}) {
    _cart = _cart.addOrUpdate(
      CartItem(product: product, quantity: quantity, wantsInstallation: wantsInstallation),
    );
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    _cart = _cart.updateQuantity(productId, quantity);
    notifyListeners();
  }

  void removeProduct(String productId) {
    _cart = _cart.removeProduct(productId);
    notifyListeners();
  }

  void clear() {
    _cart = Cart.empty;
    notifyListeners();
  }
}
