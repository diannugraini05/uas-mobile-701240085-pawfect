import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/schedule.dart';
import '../../providers/auth_provider.dart';
import '../../providers/pet_provider.dart';
import '../../providers/schedule_provider.dart';
import '../../utils/format.dart';
import '../../widgets/state_views.dart';

class ScheduleFormScreen extends StatefulWidget {
  const ScheduleFormScreen({super.key});

  @override
  State<ScheduleFormScreen> createState() => _ScheduleFormScreenState();
}

class _ScheduleFormScreenState extends State<ScheduleFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesCtrl = TextEditingController();
  int? _petId;
  String _type = Schedule.types.first;
  DateTime? _date;
  TimeOfDay _time = const TimeOfDay(hour: 9, minute: 0);
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final pets = context.read<PetProvider>().pets;
    if (pets.isNotEmpty) _petId = pets.first.id;
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate(FormFieldState<DateTime> state) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() => _date = picked);
      state.didChange(picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null && mounted) {
      setState(() => _time = picked);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final date = _date!;
    final when = DateTime(
      date.year,
      date.month,
      date.day,
      _time.hour,
      _time.minute,
    );
    final messenger = ScaffoldMessenger.of(context);
    if (when.isBefore(DateTime.now())) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Waktu jadwal sudah lewat')),
      );
      return;
    }

    final user = context.read<AuthProvider>().user!;
    final provider = context.read<ScheduleProvider>();
    final navigator = Navigator.of(context);

    setState(() => _saving = true);
    final ok = await provider.addSchedule(
      Schedule(
        petId: _petId!,
        type: _type,
        dateTime: when,
        notes: _notesCtrl.text.trim(),
      ),
      user,
    );
    if (!mounted) return;
    setState(() => _saving = false);

    if (ok) {
      navigator.pop();
      messenger.showSnackBar(
        const SnackBar(content: Text('Jadwal berhasil dibuat')),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Gagal menyimpan')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pets = context.watch<PetProvider>().pets;

    if (pets.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Tambah Jadwal')),
        body: const EmptyView(
          icon: Icons.pets,
          title: 'Belum ada hewan',
          message: 'Tambahkan hewan dulu di tab Hewan sebelum membuat jadwal.',
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Jadwal')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Pilih hewan',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (final pet in pets)
                    ChoiceChip(
                      label: Text(pet.name),
                      selected: _petId == pet.id,
                      onSelected: (_) => setState(() => _petId = pet.id),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Jenis perawatan',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (final type in Schedule.types)
                    ChoiceChip(
                      label: Text(type),
                      selected: _type == type,
                      onSelected: (_) => setState(() => _type = type),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Tanggal',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              FormField<DateTime>(
                validator: (_) =>
                    _date == null ? 'Tanggal wajib dipilih' : null,
                builder: (state) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => _pickDate(state),
                      icon: const Icon(Icons.calendar_today),
                      label: Text(
                        _date == null ? 'Pilih tanggal' : formatTanggal(_date!),
                      ),
                    ),
                    if (state.hasError)
                      Padding(
                        padding: const EdgeInsets.only(top: 6, left: 12),
                        child: Text(
                          state.errorText!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text('Jam', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _pickTime,
                icon: const Icon(Icons.access_time),
                label: Text(_time.format(context)),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _notesCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Catatan (opsional)',
                  alignLabelWithHint: true,
                  prefixIcon: Icon(Icons.notes),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Simpan Jadwal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
