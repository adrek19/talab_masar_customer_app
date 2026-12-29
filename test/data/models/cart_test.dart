import 'package:flutter_test/flutter_test.dart';
import 'package:talab_masar/data/models/cart_item.dart';
import 'package:talab_masar/data/models/product.dart';

/// اختبار منطق السلة وحده، دون تشغيل أي واجهة أو اتصال Supabase — هذا هو
/// الهدف من فصل منطق الحساب داخل النموذج (Model) بدل الـ View: يُختبر
/// بثوانٍ، ويضبط قواعد العمل الحساسة ماليًا (التوصيل المجاني والضريبة).
void main() {
  final cement = const Product(
    id: 'p1',
    categoryId: 'c1',
    kind: ProductKind.material,
    sku: 'CEM-50',
    nameAr: 'إسمنت أبيض',
    salePrice: 16,
    unit: 'كيس',
  );

  group('Cart', () {
    test('إضافة نفس الصنف مرتين تجمع الكمية بدل تكرار السطر', () {
      final cart = const Cart()
          .addOrUpdate(CartItem(product: cement, quantity: 2))
          .addOrUpdate(CartItem(product: cement, quantity: 3));

      expect(cart.items, hasLength(1));
      expect(cart.items.single.quantity, 5);
    });

    test('التوصيل مجاني فقط عند بلوغ الحد الأدنى', () {
      final belowThreshold =
          const Cart().addOrUpdate(CartItem(product: cement, quantity: 10)); // 160 ريال
      expect(belowThreshold.subtotal, 160);
      expect(belowThreshold.deliveryFee0, Cart.deliveryFee);

      final aboveThreshold =
          const Cart().addOrUpdate(CartItem(product: cement, quantity: 40)); // 640 ريال
      expect(aboveThreshold.subtotal, greaterThanOrEqualTo(Cart.freeDeliveryThreshold));
      expect(aboveThreshold.deliveryFee0, 0);
    });

    test('تحديث الكمية إلى صفر يحذف الصنف من السلة', () {
      final cart = const Cart().addOrUpdate(CartItem(product: cement, quantity: 2));
      final updated = cart.updateQuantity(cement.id, 0);
      expect(updated.isEmpty, isTrue);
    });

    test('الإجمالي يشمل المجموع الفرعي والضريبة والتوصيل', () {
      final cart = const Cart().addOrUpdate(CartItem(product: cement, quantity: 10));
      expect(cart.total, cart.subtotal + cart.vatAmount + cart.deliveryFee0);
    });
  });
}
