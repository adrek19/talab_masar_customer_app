import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:talab_masar/data/repositories/demo_data.dart';
import 'package:talab_masar/l10n/app_localizations.dart';
import 'package:talab_masar/ui/catalog/widgets/product_card.dart';

void main() {
  testWidgets('بطاقة كل صنف تتسع لمحتواها على جوال صغير', (tester) async {
    for (final product in demoProducts) {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Center(
            child: SizedBox(
              width: 138, // عرض البطاقة على شاشة 320
              height: productCardHeight,
              child: ProductCard(product: product, onAdd: (_) {}),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull, reason: product.sku);
    }
  });
}
