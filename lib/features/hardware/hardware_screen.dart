import 'package:flutter/material.dart';
import '../../app/app_theme.dart';
import '../../shared/metric_placeholder_card.dart';

class HardwareScreen extends StatelessWidget {
  const HardwareScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: const <Widget>[
          Text('Hardware sensors', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text('Only sensors supported by the desktop Bridge will be displayed.', style: TextStyle(color: AppColors.textSecondary)),
          SizedBox(height: 18),
          MetricPlaceholderCard(label: 'CPU temperature', icon: Icons.memory),
          SizedBox(height: 12),
          MetricPlaceholderCard(label: 'GPU temperature', icon: Icons.developer_board),
          SizedBox(height: 12),
          MetricPlaceholderCard(label: 'Fan speed', icon: Icons.air, unit: ' RPM'),
        ],
      );
}
