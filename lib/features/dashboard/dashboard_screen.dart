import 'package:flutter/material.dart';
import '../../app/app_theme.dart';
import '../../shared/metric_placeholder_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          Text('Your system at a glance', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          const Text('Read-only monitoring for your paired desktop.', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.surfaceRaised,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.divider),
            ),
            child: const Row(
              children: <Widget>[
                Icon(Icons.desktop_windows, color: AppColors.primary, size: 30),
                SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                  Text('No desktop connected', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Pair with HWcontrol2.0 on your PC.', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                ])),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Live telemetry', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const GridView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.2),
            children: <Widget>[
              MetricPlaceholderCard(label: 'CPU temperature', icon: Icons.memory),
              MetricPlaceholderCard(label: 'GPU temperature', icon: Icons.developer_board),
              MetricPlaceholderCard(label: 'CPU usage', icon: Icons.speed, unit: '%'),
              MetricPlaceholderCard(label: 'Memory usage', icon: Icons.storage, unit: '%'),
            ],
          ),
          const SizedBox(height: 18),
          const Text('This app is monitoring-only. It cannot change fan speeds, profiles, or PC settings.', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        ],
      );
}
