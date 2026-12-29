import 'package:flutter/foundation.dart';

import '../../../core/command/command.dart';
import '../../../core/result/result.dart';
import '../../../data/models/order.dart';
import '../../../data/repositories/order_repository.dart';

class OrdersViewModel extends ChangeNotifier {
  OrdersViewModel(this._orderRepository) {
    load = Command0<List<Order>>(_load)..execute();
  }

  final OrderRepository _orderRepository;
  late final Command0<List<Order>> load;

  List<Order> _orders = const [];
  List<Order> get orders => _orders;

  Future<Result<List<Order>>> _load() async {
    final result = await _orderRepository.fetchMyOrders();
    if (result case Ok<List<Order>>(value: final orders)) {
      _orders = orders;
      notifyListeners();
    }
    return result;
  }
}
