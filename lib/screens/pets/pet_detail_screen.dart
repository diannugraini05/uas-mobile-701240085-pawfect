import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/pet.dart';
import '../../providers/auth_provider.dart';
import '../../providers/pet_provider.dart';
import '../../providers/schedule_provider.dart';
import '../../theme/app_theme.dart';
import 'pet_form_screen.dart';

class PetDetailScreen extends StatelessWidget {
  final Pet pet;

  const PetDetailScreen({super.key, required this.pet});

  Future<void> _confirmDelete(BuildContext context, Pet current) async {
    final provider = context.read<PetProvider>();
    final schedules = context.read<ScheduleProvider>();
    final user = context.read<AuthProvider>().user!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus hewan?'),
        content: Text(
          'Data ${current.name} akan dihapus permanen beserta jadwalnya.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    final ok = await provider.deletePet(current, user);
    if (ok) {
      schedules.load(user);
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(content: Text('${current.name} berhasil dihapus')),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Gagal menghapus')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PetProvider>();
    final user = context.watch<AuthProvider>().user;
    final matches = provider.pets.where((p) => p.id == pet.id);
    final current = matches.isEmpty ? pet : matches.first;
    final canEdit = user != null && !user.isOwner;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil Hewan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          const Center(
            child: CircleAvatar(
              radius: 56,
              backgroundColor: Color(0xFFFFE4EC),
              child: Icon(Icons.pets, size: 56, color: AppTheme.pink),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              current.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                _InfoTile(label: 'Jenis', value: current.species),
                _InfoTile(label: 'Jenis kelamin', value: current.gender),
                _InfoTile(label: 'Usia', value: '${current.ageYears} tahun'),
                _InfoTile(
                  label: 'Berat badan',
                  value: '${current.weightKg.toStringAsFixed(1)} kg',
                ),
                _InfoTile(
                  label: 'Catatan',
                  value: current.notes.isEmpty ? '-' : current.notes,
                ),
              ],
            ),
          ),
          if (canEdit) ...[
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PetFormScreen(pet: current),
                ),
              ),
              icon: const Icon(Icons.edit),
              label: const Text('Edit Profil'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => _confirmDelete(context, current),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
              ),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus Hewan'),
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;

  const _InfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      title: Text(label, style: const TextStyle(color: Colors.black54)),
      trailing: Text(
        value,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}
