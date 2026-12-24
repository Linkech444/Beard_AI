import 'package:beard_ai/widgets/placeholder_screen.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      eyebrow: 'PROFILE',
      headline: 'Your preferences, your privacy.',
      intro:
          'Manage your preferences and privacy settings. Nothing here '
          'is saved yet; profile features are still being planned.',
      icon: Icons.person_outline,
      features: [
        PlannedFeature(
          icon: Icons.tune,
          title: 'Style preferences',
          description:
              'Tell the app what you like so suggestions can '
              'reflect it.',
        ),
        PlannedFeature(
          icon: Icons.lock_outline,
          title: 'Privacy controls',
          description:
              'Control what stays on your device and whether '
              'any optional cloud feature is used.',
        ),
        PlannedFeature(
          icon: Icons.bookmark_border,
          title: 'Saved looks',
          description: 'Keep styles you want to come back to.',
        ),
      ],
    );
  }
}
