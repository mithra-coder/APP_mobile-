import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: colors.surfaceContainerLow,
            child: const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text(AppConstants.appName),
              subtitle: Text('Version ${AppConstants.appVersion} • ${AppConstants.packageId}'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: colors.surfaceContainerLow,
            child: const ListTile(
              leading: Icon(Icons.offline_bolt_outlined),
              title: Text('Offline-first design'),
              subtitle: Text('Core app state and preferences stay stored locally on the device.'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: colors.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.palette_outlined, color: colors.primary),
                      const SizedBox(width: 12),
                      Text(
                        'Appearance',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(value: ThemeMode.system, label: Text('System')),
                        ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                        ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                      ],
                      selected: {themeMode},
                      onSelectionChanged: (selection) {
                        if (selection.isNotEmpty) {
                          onThemeModeChanged(selection.first);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
