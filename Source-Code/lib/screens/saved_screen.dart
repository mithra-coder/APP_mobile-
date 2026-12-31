import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: const EmptyStateView(
        icon: Icons.bookmark_outline,
        title: 'No saved items yet',
        message: 'Items you bookmark will be stored locally on your device for offline access.',
      ),
    );
  }
}
