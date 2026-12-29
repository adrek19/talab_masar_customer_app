import 'product.dart';

/// سطر واحد داخل سلة العميل. يُحسب إجماليه من سعر الصنف وقت الإضافة،
/// حتى لو تغيّر سعر الصنف لاحقاً في الكتالوج قبل إتمام الدفع.
class CartItem {
  const CartItem({
    required this.product,
    required this.quantity,
    this.wantsInstallation = false,
  });

  final Product product;
  final int quantity;

  /// هل يحتاج العميل تركيباً لهذا الصنف (يظهر فقط للمواد لا الخدمات).
  final bool wantsInstallation;

  double get lineTotal => product.salePrice * quantity;

  CartItem copyWith({int? quantity, bool? wantsInstallation}) => CartItem(
        product: product,
        quantity: quantity ?? this.quantity,
        wantsInstallation: wantsInstallation ?? this.wantsInstallation,
      );

  @override
  bool operator ==(Object other) =>
      other is CartItem && other.product.id == product.id;

  @override
  int get hashCode => product.id.hashCode;
}

/// السلة كاملة، بمنطق الحساب في مكان واحد بدل تكراره في كل شاشة.
class Cart {
  const Cart({this.items = const []});

  final List<CartItem> items;

  bool get isEmpty => items.isEmpty;
  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);
  double get subtotal => items.fold(0, (sum, i) => sum + i.lineTotal);

  /// حد التوصيل المجاني، كما في دراسة الجدوى: 550 ريالاً.
  static const double freeDeliveryThreshold = 550;
  static const double deliveryFee = 48;

  double get deliveryFee0 => subtotal >= freeDeliveryThreshold ? 0 : deliveryFee;
  static const double vatRate = 0.15;
  double get vatAmount => subtotal * vatRate;
  double get total => subtotal + vatAmount + deliveryFee0;

  Cart addOrUpdate(CartItem item) {
    final existingIndex = items.indexWhere((i) => i.product.id == item.product.id);
    if (existingIndex == -1) {
      return Cart(items: [...items, item]);
    }
    final updated = [...items];
    updated[existingIndex] =
        updated[existingIndex].copyWith(quantity: updated[existingIndex].quantity + item.quantity);
    return Cart(items: updated);
  }

  Cart updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      return removeProduct(productId);
    }
    return Cart(
      items: [
        for (final i in items)
          if (i.product.id == productId) i.copyWith(quantity: quantity) else i,
      ],
    );
  }

  Cart removeProduct(String productId) =>
      Cart(items: items.where((i) => i.product.id != productId).toList());

  static const Cart empty = Cart();
}
