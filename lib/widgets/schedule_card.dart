import 'package:flutter/material.dart';

import '../models/schedule.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import 'status_chip.dart';

class ScheduleCard extends StatelessWidget {
  final Schedule schedule;
  final bool showOwner;
  final VoidCallback onTap;
  final EdgeInsetsGeometry margin;

  const ScheduleCard({
    super.key,
    required this.schedule,
    required this.showOwner,
    required this.onTap,
    this.margin = const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
  });

  static IconData iconFor(String type) {
    switch (type) {
      case 'Grooming':
        return Icons.content_cut;
      case 'Mandi':
        return Icons.bathtub_outlined;
      case 'Vaksinasi':
        return Icons.medical_services_outlined;
      default:
        return Icons.pets;
    }
  }

  @override
  Widget build(BuildContext context) {
    final when =
        '${formatTanggal(schedule.dateTime)} • ${formatJam(schedule.dateTime)}';
    return Card(
      margin: margin,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        isThreeLine: showOwner,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFFFE4EC),
          child: Icon(iconFor(schedule.type), color: AppTheme.pink),
        ),
        title: Text(
          '${schedule.type} • ${schedule.petName ?? '-'}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          showOwner ? '$when\nPemilik: ${schedule.ownerName ?? '-'}' : when,
        ),
        trailing: StatusChip(status: schedule.status),
      ),
    );
  }
}
