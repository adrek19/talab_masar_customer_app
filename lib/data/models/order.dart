/// حالة الطلب، تطابق مخطط حالة الطلب في دراسة الجدوى.
enum OrderStatus {
  openCart,
  awaitingPayment,
  confirmed,
  preparing,
  outForDelivery,
  delivered,
  completed,
  cancelled,
  refunded;

  static OrderStatus fromJson(String value) => OrderStatus.values.firstWhere(
        (s) => s.name == value,
        orElse: () => OrderStatus.openCart,
      );

  String get labelAr => switch (this) {
        OrderStatus.openCart => 'سلة مفتوحة',
        OrderStatus.awaitingPayment => 'بانتظار الدفع',
        OrderStatus.confirmed => 'مؤكد',
        OrderStatus.preparing => 'قيد التجهيز',
        OrderStatus.outForDelivery => 'خرج للتوصيل',
        OrderStatus.delivered => 'تم التسليم',
        OrderStatus.completed => 'مكتمل',
        OrderStatus.cancelled => 'ملغي',
        OrderStatus.refunded => 'مسترد المبلغ',
      };
}

class OrderItem {
  const OrderItem({
    required this.productId,
    required this.nameAr,
    required this.quantity,
    required this.unitPrice,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
        productId: json['product_id'] as String,
        nameAr: json['name_ar'] as String? ?? '',
        quantity: (json['qty'] as num).toInt(),
        unitPrice: (json['unit_price'] as num).toDouble(),
      );

  final String productId;
  final String nameAr;
  final int quantity;
  final double unitPrice;

  double get lineTotal => unitPrice * quantity;
}

/// طلب العميل الكامل، كما يُعرض في شاشتَي «طلباتي» وتتبّع الطلب.
class Order {
  const Order({
    required this.id,
    required this.status,
    required this.total,
    required this.deliveryFee,
    required this.vatAmount,
    required this.placedAt,
    this.items = const [],
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json['id'] as String,
        status: OrderStatus.fromJson(json['status'] as String? ?? 'open_cart'),
        total: (json['total'] as num).toDouble(),
        deliveryFee: (json['delivery_fee'] as num? ?? 0).toDouble(),
        vatAmount: (json['vat_amount'] as num? ?? 0).toDouble(),
        placedAt: DateTime.parse(json['placed_at'] as String),
        items: (json['order_items'] as List<dynamic>? ?? [])
            .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  final String id;
  final OrderStatus status;
  final double total;
  final double deliveryFee;
  final double vatAmount;
  final DateTime placedAt;
  final List<OrderItem> items;
}
