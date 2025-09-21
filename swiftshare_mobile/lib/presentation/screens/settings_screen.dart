import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: _buildSettingsList(context),
    );
  }

  Widget _buildSettingsList(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSectionHeader(context, 'App Settings'),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Dark Mode'),
                subtitle: const Text('Use dark theme'),
                value: Theme.of(context).brightness == Brightness.dark,
                onChanged: (value) {
                  // TODO: Implement theme switching
                },
              ),
              SwitchListTile(
                title: const Text('Notifications'),
                subtitle: const Text('Enable push notifications'),
                value: true,
                onChanged: (value) {
                  // TODO: Implement notification settings
                },
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 24),
        _buildSectionHeader(context, 'Video Settings'),
        Card(
          child: Column(
            children: [
              ListTile(
                title: const Text('Video Quality'),
                subtitle: const Text('Auto'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Show video quality options
                },
              ),
              SwitchListTile(
                title: const Text('Auto-sync Playback'),
                subtitle: const Text('Automatically sync with room host'),
                value: true,
                onChanged: (value) {
                  // TODO: Implement auto-sync settings
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),
        _buildSectionHeader(context, 'About'),
        Card(
          child: Column(
            children: [
              ListTile(
                title: const Text('About SwiftShare'),
                subtitle: const Text('Video sharing with real-time sync'),
                trailing: const Icon(Icons.info),
                onTap: () => _showAboutDialog(context),
              ),
              FutureBuilder<PackageInfo>(
                future: PackageInfo.fromPlatform(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const ListTile(
                      title: Text('Version'),
                      subtitle: Text('Loading...'),
                    );
                  }

                  final info = snapshot.data!;
                  return ListTile(
                    title: const Text('Version'),
                    subtitle: Text('${info.version} (${info.buildNumber})'),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'SwiftShare',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.video_library, size: 48),
      children: const [
        Text('A video sharing app with real-time synchronization and chat features.'),
      ],
    );
  }

}