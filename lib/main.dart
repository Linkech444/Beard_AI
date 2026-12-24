import 'package:beard_ai/app/app_shell.dart';
import 'package:beard_ai/app/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const BeardAIApp());
}

class BeardAIApp extends StatelessWidget {
  const BeardAIApp({super.key});

  // Kept as aliases of the shared theme constants so existing references
  // to BeardAIApp.background / surface / gold continue to work.
  static const Color background = AppTheme.background;
  static const Color surface = AppTheme.surface;
  static const Color gold = AppTheme.gold;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BEARD AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const AppShell(),
    );
  }
}
