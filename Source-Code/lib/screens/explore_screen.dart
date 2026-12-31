import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explore')),
      body: const EmptyStateView(
        icon: Icons.explore_outlined,
        title: 'Explore MarabuBridge',
        message: 'Feature modules will appear here as the next milestones are added.',
      ),
    );
  }
}
