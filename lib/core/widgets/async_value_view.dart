import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../command/command.dart';
import '../result/result.dart' show Error;

/// غلاف واحد يعرض: مؤشر تحميل أثناء تنفيذ [command]، أو رسالة خطأ مع زر
/// إعادة المحاولة عند الفشل، أو [builder] عند النجاح. يُستخدم في كل شاشة
/// تعتمد على Command، فلا تتكرر هذه الحالات الثلاث في كل ملف.
class CommandBuilder<T> extends StatelessWidget {
  const CommandBuilder({
    super.key,
    required this.command,
    required this.builder,
    this.onRetry,
  });

  final Command<T> command;
  final WidgetBuilder builder;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: command,
      builder: (context, _) {
        if (command.isRunning && command.lastResult == null) {
          return const Center(child: CircularProgressIndicator());
        }
        final result = command.lastResult;
        if (result case Error(:final error)) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 40),
                  const SizedBox(height: 8),
                  Text(error.toString(), textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  if (onRetry != null)
                    OutlinedButton(onPressed: onRetry, child: Text(AppLocalizations.of(context)!.retry)),
                ],
              ),
            ),
          );
        }
        return builder(context);
      },
    );
  }
}
