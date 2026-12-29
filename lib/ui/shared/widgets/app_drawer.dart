import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/locale/locale_provider.dart';
import '../../../core/providers.dart';
import '../../../core/router/app_router.dart';
import '../../../l10n/app_localizations.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isSignedIn = ref.watch(isSignedInProvider).valueOrNull ?? false;

    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
              child: Image.asset(
                'assets/images/logo.png',
                height: 72,
                fit: BoxFit.contain,
                // اسم التطبيق بديلاً إن لم يوجد ملف الشعار.
                errorBuilder: (context, _, _) => Text(
                  l10n.appTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.storefront_outlined),
              title: Text(l10n.navCatalog),
              onTap: () {
                Navigator.of(context).pop();
                context.go(AppRoute.catalog);
              },
            ),
            ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: Text(l10n.navOrders),
              onTap: () {
                Navigator.of(context).pop();
                context.push(AppRoute.orders);
              },
            ),
            ListTile(
              leading: Icon(isSignedIn ? Icons.person : Icons.person_outline),
              title: Text(isSignedIn ? l10n.navAccount : l10n.navLogin),
              onTap: () {
                Navigator.of(context).pop();
                context.push(isSignedIn ? AppRoute.account : AppRoute.login);
              },
            ),
            const Spacer(),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(l10n.navLanguage),
              onTap: () {
                Navigator.of(context).pop();
                toggleLocale(ref);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
