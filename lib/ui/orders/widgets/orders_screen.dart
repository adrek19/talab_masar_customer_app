import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/config/env.dart';
import '../../../core/providers.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../l10n/app_localizations.dart';
import '../order_status_l10n.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    // طلبات الخادم مرتبطة بحساب العميل، فلا تُطلب قبل تسجيل الدخول.
    final isSignedIn = ref.watch(isSignedInProvider).valueOrNull ?? false;
    if (Env.isConfigured && !isSignedIn) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.navOrders)),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.ordersSignInPrompt),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => context.push(AppRoute.login),
                child: Text(l10n.navLogin),
              ),
            ],
          ),
        ),
      );
    }

    final viewModel = ref.watch(ordersViewModelProvider);
    final currency = NumberFormat.currency(locale: 'ar_SA', symbol: 'ر.س', decimalDigits: 2);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navOrders)),
      body: CommandBuilder(
        command: viewModel.load,
        onRetry: viewModel.load.execute,
        builder: (context) {
          final orders = viewModel.orders;
          if (orders.isEmpty) {
            return Center(child: Text(l10n.ordersEmpty));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final order = orders[index];
              return Card(
                child: ListTile(
                  title: Text(l10n.orderNumber(order.id)),
                  subtitle: Text(order.status.label(l10n)),
                  trailing: Text(currency.format(order.total)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
