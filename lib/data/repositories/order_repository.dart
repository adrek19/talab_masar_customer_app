import '../../core/result/result.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../services/order_service.dart';

abstract class OrderRepository {
  Future<Result<List<Order>>> fetchMyOrders();
  Future<Result<Order>> fetchById(String orderId);
  Future<Result<Order>> placeOrder({required Cart cart, required String addressId});
}

class OrderRepositorySupabase implements OrderRepository {
  OrderRepositorySupabase(this._service);

  final OrderService _service;

  @override
  Future<Result<List<Order>>> fetchMyOrders() async {
    try {
      return Ok(await _service.fetchMyOrders());
    } catch (e) {
      return Error(_wrap(e));
    }
  }

  @override
  Future<Result<Order>> fetchById(String orderId) async {
    try {
      return Ok(await _service.fetchById(orderId));
    } catch (e) {
      return Error(_wrap(e));
    }
  }

  @override
  Future<Result<Order>> placeOrder({
    required Cart cart,
    required String addressId,
  }) async {
    try {
      final order = await _service.placeOrder(cart: cart, addressId: addressId);
      return Ok(order);
    } catch (e) {
      return Error(_wrap(e));
    }
  }

  Exception _wrap(Object e) =>
      e is Exception ? e : Exception('تعذّر إتمام الطلب: $e');
}

/// تنفيذ تجريبي بلا شبكة: يحتفظ بالطلبات في الذاكرة طوال عمر التطبيق
/// فقط، ويبدأ بطلب تجريبي واحد ليظهر شيء في «طلباتي» من أول تشغيل.
class FakeOrderRepository implements OrderRepository {
  final List<Order> _orders = [
    Order(
      id: 'DEMO-001',
      status: OrderStatus.delivered,
      total: 612.5,
      deliveryFee: 0,
      vatAmount: 79.9,
      placedAt: DateTime.now().subtract(const Duration(days: 3)),
      items: const [
        OrderItem(
          productId: 'demo-cement',
          nameAr: 'إسمنت مقاوم 50 كجم',
          quantity: 10,
          unitPrice: 19.5,
        ),
        OrderItem(
          productId: 'demo-mixer',
          nameAr: 'خلاط مغسلة كروم',
          quantity: 2,
          unitPrice: 165,
        ),
      ],
    ),
  ];

  @override
  Future<Result<List<Order>>> fetchMyOrders() async =>
      Ok(List.unmodifiable(_orders.reversed));

  @override
  Future<Result<Order>> fetchById(String orderId) async {
    final match = _orders.where((o) => o.id == orderId);
    if (match.isEmpty) {
      return Error(Exception('الطلب غير موجود'));
    }
    return Ok(match.first);
  }

  @override
  Future<Result<Order>> placeOrder({
    required Cart cart,
    required String addressId,
  }) async {
    final order = Order(
      id: 'DEMO-${(_orders.length + 1).toString().padLeft(3, '0')}',
      status: OrderStatus.confirmed,
      total: cart.total,
      deliveryFee: cart.deliveryFee0,
      vatAmount: cart.vatAmount,
      placedAt: DateTime.now(),
      items: cart.items
          .map((i) => OrderItem(
                productId: i.product.id,
                nameAr: i.product.nameAr,
                quantity: i.quantity,
                unitPrice: i.product.salePrice,
              ))
          .toList(),
    );
    _orders.add(order);
    return Ok(order);
  }
}
