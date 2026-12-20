import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const BeardAIApp());
}

class BeardAIApp extends StatelessWidget {
  const BeardAIApp({super.key});

  static const Color background = Color(0xFF111111);
  static const Color surface = Color(0xFF1D1D1D);
  static const Color gold = Color(0xFFD6B27A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BEARD AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _showAnalysisMessage(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: BeardAIApp.surface,
        title: const Text('Beard analysis'),
        content: const Text(
          'Your personal beard analysis experience is coming soon.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 18),
              Row(
                children: [
                  const Icon(
                    Icons.face_retouching_natural,
                    color: BeardAIApp.gold,
                    size: 34,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'BEARD AI',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.settings_outlined),
                  ),
                ],
              ),
              const SizedBox(height: 38),
              const Text(
                'YOUR PERSONAL BEARD STUDIO',
                style: TextStyle(
                  color: BeardAIApp.gold,
                  letterSpacing: 2,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Know your beard.\nOwn your style.',
                style: TextStyle(
                  fontSize: 35,
                  height: 1.2,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Discover your beard profile and find the styles '
                'that suit your face and growth pattern.',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: BeardAIApp.surface,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: BeardAIApp.gold.withValues(alpha: 0.25),
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.face_6_outlined,
                      size: 76,
                      color: BeardAIApp.gold,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Your beard journey starts here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 9),
                    const Text(
                      'Get ready to understand your beard '
                      'and discover your next look.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white60,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: FilledButton.icon(
                        onPressed: () => _showAnalysisMessage(context),
                        style: FilledButton.styleFrom(
                          backgroundColor: BeardAIApp.gold,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                        ),
                        icon: const Icon(Icons.camera_alt_outlined),
                        label: const Text(
                          'START BEARD ANALYSIS',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'EXPLORE',
                style: TextStyle(
                  color: BeardAIApp.gold,
                  letterSpacing: 2,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              const Row(
                children: [
                  Expanded(
                    child: _FeatureCard(
                      icon: Icons.style_outlined,
                      title: 'Beard styles',
                      subtitle: 'Find your look',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _FeatureCard(
                      icon: Icons.content_cut,
                      title: 'Shaving guide',
                      subtitle: 'Trim with confidence',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              const Center(
                child: Text(
                  'YOUR STYLE. YOUR BEARD. YOUR RULES.',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 10,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: BeardAIApp.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: BeardAIApp.gold, size: 28),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
