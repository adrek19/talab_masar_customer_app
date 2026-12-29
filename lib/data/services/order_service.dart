import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/cart_item.dart';
import '../models/order.dart';

class OrderService {
  OrderService(this._client);

  final SupabaseClient _client;

  Future<List<Order>> fetchMyOrders() async {
    final userId = _client.auth.currentUser?.id;
    final rows = await _client
        .from('orders')
        .select('*, order_items(*)')
        .eq('customer_id', userId as Object)
        .order('placed_at', ascending: false);
    return rows.map((row) => Order.fromJson(row)).toList();
  }

  Future<Order> fetchById(String orderId) async {
    final row = await _client
        .from('orders')
        .select('*, order_items(*)')
        .eq('id', orderId)
        .single();
    return Order.fromJson(row);
  }

  /// ينشئ الطلب وبنوده في استدعاء واحد عبر دالة قاعدة بيانات (RPC)، بدل
  /// عدة عمليات إدراج منفصلة قد تترك بيانات ناقصة لو فشلت إحداها.
  Future<Order> placeOrder({
    required Cart cart,
    required String addressId,
  }) async {
    final row = await _client.rpc('place_order', params: {
      'p_address_id': addressId,
      'p_items': cart.items
          .map((i) => {
                'product_id': i.product.id,
                'qty': i.quantity,
                'wants_installation': i.wantsInstallation,
              })
          .toList(),
    });
    return Order.fromJson(row as Map<String, dynamic>);
  }
}
