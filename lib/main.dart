import 'package:material_ui/material_ui.dart';

void main() {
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
