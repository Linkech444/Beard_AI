import 'package:beard_ai/widgets/placeholder_screen.dart';
import 'package:material_ui/material_ui.dart';

class ShavingGuideScreen extends StatelessWidget {
  const ShavingGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      eyebrow: 'SHAVING GUIDE',
      headline: 'Trim with confidence.',
      intro:
          'Step-by-step guidance for trimming and shaving. This section '
          'is a placeholder while the guide is being planned.',
      icon: Icons.content_cut,
      features: [
        PlannedFeature(
          icon: Icons.format_list_numbered,
          title: 'Step-by-step routines',
          description: 'Clear instructions for trimming and shaving.',
        ),
        PlannedFeature(
          icon: Icons.straighten,
          title: 'Trimmer guard suggestions',
          description: 'Guidance on guard lengths for different looks.',
        ),
        PlannedFeature(
          icon: Icons.linear_scale,
          title: 'Neckline and cheek-line guides',
          description:
              'Adjustable overlay guides. These are '
              'recommendations only, not guaranteed safe cutting '
              'boundaries.',
        ),
      ],
    );
  }
}
