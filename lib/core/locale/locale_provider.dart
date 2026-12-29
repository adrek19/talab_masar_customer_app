import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' show Locale;

final localeProvider = StateProvider<Locale>((ref) => const Locale('ar'));

void toggleLocale(WidgetRef ref) {
  final current = ref.read(localeProvider);
  ref.read(localeProvider.notifier).state =
      current.languageCode == 'ar' ? const Locale('en') : const Locale('ar');
}
