import '../../data/models/order.dart';
import '../../l10n/app_localizations.dart';

extension OrderStatusL10n on OrderStatus {
  String label(AppLocalizations l10n) => switch (this) {
        OrderStatus.openCart => l10n.statusOpenCart,
        OrderStatus.awaitingPayment => l10n.statusAwaitingPayment,
        OrderStatus.confirmed => l10n.statusConfirmed,
        OrderStatus.preparing => l10n.statusPreparing,
        OrderStatus.outForDelivery => l10n.statusOutForDelivery,
        OrderStatus.delivered => l10n.statusDelivered,
        OrderStatus.completed => l10n.statusCompleted,
        OrderStatus.cancelled => l10n.statusCancelled,
        OrderStatus.refunded => l10n.statusRefunded,
      };
}
