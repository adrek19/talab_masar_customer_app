import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'config/env.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/cart_repository.dart';
import '../data/repositories/category_repository.dart';
import '../data/repositories/order_repository.dart';
import '../data/repositories/product_repository.dart';
import '../data/services/auth_service.dart';
import '../data/services/category_service.dart';
import '../data/services/order_service.dart';
import '../data/services/product_service.dart';
import '../ui/auth/view_models/auth_view_model.dart';
import '../ui/cart/view_models/cart_view_model.dart';
import '../ui/catalog/view_models/catalog_view_model.dart';
import '../ui/orders/view_models/orders_view_model.dart';

/// كل الاعتماديات تُركَّب هنا مرة واحدة، من الأسفل للأعلى:
/// SupabaseClient -> Service -> Repository. أي شاشة تطلب الـ Repository
/// فقط، ولا تعرف شيئاً عن Supabase أو Service — هذا هو حقن الاعتماديات
/// (Dependency Injection) الذي توصي به بنية Flutter الرسمية.

final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

// --- Services ---

final productServiceProvider = Provider<ProductService>((ref) {
  return ProductService(ref.watch(supabaseClientProvider));
});

final orderServiceProvider = Provider<OrderService>((ref) {
  return OrderService(ref.watch(supabaseClientProvider));
});

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref.watch(supabaseClientProvider));
});

final categoryServiceProvider = Provider<CategoryService>((ref) {
  return CategoryService(ref.watch(supabaseClientProvider));
});

// --- Repositories ---
// ما دام .env غير مكوَّن بمشروع Supabase حقيقي (راجع Env.isConfigured)،
// تُستخدم التنفيذات التجريبية (Fake...) تلقائياً دون أي اتصال شبكة،
// فتُعاين تجربة المستخدم كاملة بحساب اختبار ثابت (demo_data.dart) قبل
// ربط الخادم الفعلي. بمجرد وضع قيم SUPABASE_URL وSUPABASE_ANON_KEY
// الحقيقية، يتحول التطبيق تلقائياً للتنفيذ الفعلي دون أي تعديل آخر.

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  if (!Env.isConfigured) {
    return FakeProductRepository();
  }
  return ProductRepositorySupabase(ref.watch(productServiceProvider));
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  if (!Env.isConfigured) {
    return FakeCategoryRepository();
  }
  return CategoryRepositorySupabase(ref.watch(categoryServiceProvider));
});

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  if (!Env.isConfigured) {
    return FakeOrderRepository();
  }
  return OrderRepositorySupabase(ref.watch(orderServiceProvider));
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  if (!Env.isConfigured) {
    return FakeAuthRepository();
  }
  return AuthRepositorySupabase(ref.watch(authServiceProvider));
});

/// السلة Singleton واحد طوال عمر التطبيق (وليست autoDispose)، لأن
/// فقدها يعني فقدان سلة العميل عند تنقله بين الشاشات.
final cartRepositoryProvider = ChangeNotifierProvider<CartRepository>((ref) {
  return CartRepository();
});

/// حالة تسجيل الدخول كبث حيّ، لتتفاعل كل الواجهة مع تسجيل الدخول أو
/// الخروج فوراً (مثلاً: إخفاء زر الدفع إن لم يسجّل العميل دخوله).
/// يبدأ بالحالة الحالية، فلا تفوت القائمة الجانبية دخولاً سبق فتحها.
final isSignedInProvider = StreamProvider<bool>((ref) async* {
  final authRepository = ref.watch(authRepositoryProvider);
  yield authRepository.isSignedIn;
  yield* authRepository.signedInChanges;
});

// --- ViewModels ---
// autoDispose: يُتخلّص من الـ ViewModel عند مغادرة الشاشة، فلا تبقى في
// الذاكرة بعد أن يرجع العميل للصفحة الرئيسية.

final catalogViewModelProvider =
    ChangeNotifierProvider.autoDispose<CatalogViewModel>((ref) {
  return CatalogViewModel(
    ref.watch(productRepositoryProvider),
    ref.watch(categoryRepositoryProvider),
  );
});

final cartViewModelProvider = ChangeNotifierProvider<CartViewModel>((ref) {
  return CartViewModel(
    ref.watch(cartRepositoryProvider),
    ref.watch(orderRepositoryProvider),
  );
});

final ordersViewModelProvider =
    ChangeNotifierProvider.autoDispose<OrdersViewModel>((ref) {
  return OrdersViewModel(ref.watch(orderRepositoryProvider));
});

final authViewModelProvider =
    ChangeNotifierProvider.autoDispose<AuthViewModel>((ref) {
  return AuthViewModel(ref.watch(authRepositoryProvider));
});
