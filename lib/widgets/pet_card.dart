import 'package:flutter/material.dart';

import '../models/pet.dart';
import '../theme/app_theme.dart';

class PetCard extends StatelessWidget {
  final Pet pet;
  final VoidCallback onTap;

  const PetCard({super.key, required this.pet, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFFFE4EC),
          child: Icon(Icons.pets, color: AppTheme.pink),
        ),
        title: Text(
          pet.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${pet.species} • ${pet.gender} • ${pet.ageYears} th • '
          '${pet.weightKg.toStringAsFixed(1)} kg',
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
