import 'package:flutter/material.dart';
import '../app/app_theme.dart';

/// Displays no value until the Bridge supplies a real sensor reading.
class MetricPlaceholderCard extends StatelessWidget {
  const MetricPlaceholderCard({required this.label, required this.icon, this.unit = '', super.key});
  final String label;
  final IconData icon;
  final String unit;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(icon, color: AppColors.primary),
            const Spacer(),
            Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            const SizedBox(height: 4),
            Text('—$unit', style: const TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Not connected', style: TextStyle(color: AppColors.textSecondary, fontSize: 10)),
          ],
        ),
      );
}
