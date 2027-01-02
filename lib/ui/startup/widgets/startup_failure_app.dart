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
                const Text('Catatan belum bisa dibuka'),
                Text(
                  canStartOver
                      ? 'Kunci catatan di HP ini sudah tidak ada, jadi '
                            'catatan lama tidak bisa dibaca lagi.'
                      : 'Catatanmu masih tersimpan. Coba lagi sebentar lagi.',
                  textAlign: TextAlign.center,
                ),
                FilledButton(
                  onPressed: onRetry,
                  child: const Text('Coba lagi'),
                ),
                if (canStartOver)
                  TextButton(
                    onPressed: () => _confirm(context),
                    child: const Text('Mulai dari awal'),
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
        title: const Text('Hapus catatan lama?'),
        content: const Text('Catatan lama tidak bisa dikembalikan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus catatan'),
          ),
        ],
      ),
    );
    if (confirmed ?? false) onStartOver();
  }
}
