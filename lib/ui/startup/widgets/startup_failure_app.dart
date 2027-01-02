import 'package:janari/l10n/l10n.dart';
import 'package:janari/ui/core/themes/app_theme.dart';
import 'package:janari/ui/core/themes/prayer_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Replaces the app when the saved records cannot be opened.
class StartupFailureApp extends StatelessWidget {
  const StartupFailureApp({
    required this.canStartOver,
    required this.onRetry,
    required this.onStartOver,
    super.key,
  });

  /// True only when the records can never be read again.
  final bool canStartOver;
  final VoidCallback onRetry;
  final VoidCallback onStartOver;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: buildTheme(PrayerTheme.dzuhur),
      darkTheme: buildTheme(PrayerTheme.isya),
      supportedLocales: AppLocalizations.supportedLocales,
      home: _StartupFailureScreen(
        canStartOver: canStartOver,
        onRetry: onRetry,
        onStartOver: onStartOver,
      ),
    );
  }
}

class _StartupFailureScreen extends StatelessWidget {
  const _StartupFailureScreen({
    required this.canStartOver,
    required this.onRetry,
    required this.onStartOver,
  });

  final bool canStartOver;
  final VoidCallback onRetry;
  final VoidCallback onStartOver;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 16,
              children: [
                Text(
                  context.l10n.startupFailureTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLargeEmphasized,
                ),
                Text(
                  canStartOver
                      ? context.l10n.startupFailureUnreadable
                      : context.l10n.startupFailureTemporary,
                  textAlign: TextAlign.center,
                ),
                FilledButton(
                  onPressed: onRetry,
                  child: Text(context.l10n.retry),
                ),
                if (canStartOver)
                  TextButton(
                    onPressed: () => _confirm(context),
                    child: Text(context.l10n.startOver),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirm(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.startOverConfirmTitle),
        content: Text(context.l10n.startOverConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.deleteRecords),
          ),
        ],
      ),
    );
    if (confirmed ?? false) onStartOver();
  }
}
