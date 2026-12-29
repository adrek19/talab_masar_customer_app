import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../ui/account/widgets/account_screen.dart';
import '../../ui/auth/widgets/login_screen.dart';
import '../../ui/cart/widgets/cart_screen.dart';
import '../../ui/catalog/widgets/catalog_screen.dart';
import '../../ui/orders/widgets/orders_screen.dart';

/// أسماء المسارات في مكان واحد، فلا تُكتب كنصوص متفرقة عبر الكود.
abstract class AppRoute {
  static const catalog = '/';
  static const cart = '/cart';
  static const orders = '/orders';
  static const login = '/login';
  static const account = '/account';

  /// مسار تفصيل الطلب يحمل رقمه، ليفتح رابط تتبّع عميق من إشعار أو
  /// رسالة واتساب: `/orders/<id>`.
  static String orderDetail(String orderId) => '/orders/$orderId';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoute.catalog,
    routes: [
      GoRoute(path: AppRoute.catalog, builder: (context, state) => const CatalogScreen()),
      GoRoute(path: AppRoute.cart, builder: (context, state) => const CartScreen()),
      GoRoute(path: AppRoute.orders, builder: (context, state) => const OrdersScreen()),
      GoRoute(path: AppRoute.login, builder: (context, state) => const LoginScreen()),
      GoRoute(path: AppRoute.account, builder: (context, state) => const AccountScreen()),
    ],
  );
});
