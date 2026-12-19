import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/schedule.dart';
import '../../providers/auth_provider.dart';
import '../../providers/schedule_provider.dart';
import '../../theme/app_theme.dart';
import '../../utils/format.dart';
import '../../widgets/schedule_card.dart';
import '../../widgets/status_chip.dart';

class ScheduleDetailScreen extends StatelessWidget {
  final Schedule schedule;

  const ScheduleDetailScreen({super.key, required this.schedule});

  Future<void> _changeStatus(
      BuildContext context, Schedule current, String status) async {
    if (status == current.status) return;
    final provider = context.read<ScheduleProvider>();
    final user = context.read<AuthProvider>().user!;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await provider.updateStatus(current, status, user);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          ok ? 'Status diubah menjadi $status' : (provider.error ?? 'Gagal'),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(
      BuildContext context, Schedule current, bool isOwner) async {
    final provider = context.read<ScheduleProvider>();
    final user = context.read<AuthProvider>().user!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final label = isOwner ? 'Hapus' : 'Batalkan';

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('$label jadwal?'),
        content: Text(
          'Jadwal ${current.type} untuk ${current.petName ?? 'hewan'} '
          'akan dihapus.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Tidak'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(label, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    final ok = await provider.deleteSchedule(current, user);
    if (ok) {
      navigator.pop();
      messenger.showSnackBar(
        const SnackBar(content: Text('Jadwal berhasil dihapus')),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Gagal menghapus')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ScheduleProvider>();
    final user = context.watch<AuthProvider>().user;
    final matches = provider.items.where((s) => s.id == schedule.id);
    final current = matches.isEmpty ? schedule : matches.first;
    final isOwner = user?.isOwner ?? false;
    final canCancel = !isOwner && current.status == 'Terjadwal';

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Jadwal')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: const Color(0xFFFFE4EC),
              child: Icon(
                ScheduleCard.iconFor(current.type),
                size: 44,
                color: AppTheme.pink,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              current.type,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          Center(child: StatusChip(status: current.status)),
          const SizedBox(height: 16),
          Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                _Row(label: 'Hewan', value: current.petName ?? '-'),
                if (isOwner)
                  _Row(label: 'Pemilik', value: current.ownerName ?? '-'),
                _Row(label: 'Tanggal', value: formatTanggal(current.dateTime)),
                _Row(label: 'Jam', value: formatJam(current.dateTime)),
                _Row(
                  label: 'Catatan',
                  value: current.notes.isEmpty ? '-' : current.notes,
                ),
              ],
            ),
          ),
          if (isOwner) ...[
            const SizedBox(height: 24),
            const Text(
              'Ubah status perawatan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final status in Schedule.statuses)
                  ChoiceChip(
                    label: Text(status),
                    selected: current.status == status,
                    onSelected: (_) => _changeStatus(context, current, status),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () => _confirmDelete(context, current, true),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
              ),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus Jadwal'),
            ),
          ],
          if (canCancel) ...[
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () => _confirmDelete(context, current, false),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
              ),
              icon: const Icon(Icons.cancel_outlined),
              label: const Text('Batalkan Jadwal'),
            ),
          ],
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;

  const _Row({required this.label, required this.value});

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
