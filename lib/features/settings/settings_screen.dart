import 'package:flutter/material.dart';
import '../../app/app_config.dart';
import '../../app/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          Text('Settings', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          const ListTile(leading: Icon(Icons.palette_outlined, color: AppColors.primary), title: Text('Appearance'), subtitle: Text('Centralized theme tokens')),
          const Divider(),
          const ListTile(leading: Icon(Icons.security_outlined, color: AppColors.primary), title: Text('Security'), subtitle: Text('Pairing and device permissions')),
          const Divider(),
          const ListTile(leading: Icon(Icons.info_outline, color: AppColors.primary), title: Text('About'), subtitle: Text('GPL-3.0-only · Android companion')),
          const SizedBox(height: 16),
          Text('Bridge API: ${AppConfig.bridgeApiVersion}', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        ],
      );
}
