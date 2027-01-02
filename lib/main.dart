import 'package:janari/config/app_config.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // Stops a misconfigured build before anything is shown.
  // TODO(#3): provide the config through dependency injection.
  AppConfig.fromEnvironment();
  runApp(const JanariApp());
}

class JanariApp extends StatelessWidget {
  const JanariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Janari',
      home: Scaffold(body: Center(child: Text('Janari'))),
    );
  }
}
