import 'package:beard_ai/app/app_theme.dart';
import 'package:beard_ai/widgets/feature_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenBeardStyles,
    required this.onOpenShavingGuide,
  });

  final VoidCallback onOpenBeardStyles;
  final VoidCallback onOpenShavingGuide;

  void _showAnalysisMessage(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surface,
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
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),
                Row(
                  children: [
                    const Icon(
                      Icons.face_retouching_natural,
                      color: AppTheme.gold,
                      size: 34,
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'BEARD AI',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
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
                    color: AppTheme.gold,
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
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: AppTheme.gold.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.face_6_outlined,
                        size: 76,
                        color: AppTheme.gold,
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
                        style: TextStyle(color: Colors.white60, height: 1.5),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: FilledButton.icon(
                          onPressed: () => _showAnalysisMessage(context),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppTheme.gold,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                          ),
                          icon: const Icon(Icons.camera_alt_outlined),
                          label: const Text(
                            'START BEARD ANALYSIS',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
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
                    color: AppTheme.gold,
                    letterSpacing: 2,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: FeatureCard(
                        icon: Icons.style_outlined,
                        title: 'Beard styles',
                        subtitle: 'Find your look',
                        onTap: onOpenBeardStyles,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FeatureCard(
                        icon: Icons.content_cut,
                        title: 'Shaving guide',
                        subtitle: 'Trim with confidence',
                        onTap: onOpenShavingGuide,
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
      ),
    );
  }
}
