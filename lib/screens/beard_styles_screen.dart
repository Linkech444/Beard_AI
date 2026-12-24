import 'package:beard_ai/widgets/placeholder_screen.dart';
import 'package:material_ui/material_ui.dart';

class BeardStylesScreen extends StatelessWidget {
  const BeardStylesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      eyebrow: 'BEARD STYLES',
      headline: 'Find the style that fits you.',
      intro:
          'Browse beard styles and learn what suits different face '
          'shapes. This section is a placeholder while the feature is '
          'being planned.',
      icon: Icons.style_outlined,
      features: [
        PlannedFeature(
          icon: Icons.photo_library_outlined,
          title: 'Style library',
          description: 'Browse beard styles with short descriptions.',
        ),
        PlannedFeature(
          icon: Icons.face_outlined,
          title: 'Face-shape matching',
          description:
              'Explained suggestions based on your face shape, '
              'once analysis exists.',
        ),
        PlannedFeature(
          icon: Icons.auto_awesome_outlined,
          title: 'Style preview',
          description: 'A simulated preview of a style before you commit.',
        ),
      ],
    );
  }
}
