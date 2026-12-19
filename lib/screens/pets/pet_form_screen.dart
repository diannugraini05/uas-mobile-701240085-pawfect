import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/pet.dart';
import '../../providers/auth_provider.dart';
import '../../providers/pet_provider.dart';

class PetFormScreen extends StatefulWidget {
  /// Jika [pet] diisi, form dipakai untuk mengubah data. Jika kosong, menambah.
  final Pet? pet;

  const PetFormScreen({super.key, this.pet});

  @override
  State<PetFormScreen> createState() => _PetFormScreenState();
}

class _PetFormScreenState extends State<PetFormScreen> {
  static const List<String> _speciesOptions = [
    'Kucing',
    'Anjing',
    'Kelinci',
    'Lainnya',
  ];
  static const List<String> _genderOptions = ['Jantan', 'Betina'];

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _ageCtrl;
  late final TextEditingController _weightCtrl;
  late final TextEditingController _notesCtrl;
  late String _species;
  late String _gender;
  bool _saving = false;

  bool get _isEdit => widget.pet != null;

  @override
  void initState() {
    super.initState();
    final p = widget.pet;
    _nameCtrl = TextEditingController(text: p?.name ?? '');
    _ageCtrl = TextEditingController(text: p != null ? '${p.ageYears}' : '');
    _weightCtrl =
        TextEditingController(text: p != null ? '${p.weightKg}' : '');
    _notesCtrl = TextEditingController(text: p?.notes ?? '');
    _species = p?.species ?? _speciesOptions.first;
    _gender = p?.gender ?? _genderOptions.first;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    _weightCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final user = context.read<AuthProvider>().user!;
    final provider = context.read<PetProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final pet = Pet(
      id: widget.pet?.id,
      ownerId: widget.pet?.ownerId ?? user.id!,
      name: _nameCtrl.text.trim(),
      species: _species,
      gender: _gender,
      ageYears: int.parse(_ageCtrl.text.trim()),
      weightKg: double.parse(_weightCtrl.text.trim().replaceAll(',', '.')),
      notes: _notesCtrl.text.trim(),
    );

    setState(() => _saving = true);
    final ok = _isEdit
        ? await provider.updatePet(pet, user)
        : await provider.addPet(pet, user);
    if (!mounted) return;
    setState(() => _saving = false);

    if (ok) {
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            _isEdit ? 'Data hewan diperbarui' : 'Hewan berhasil ditambahkan',
          ),
        ),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Gagal menyimpan')),
      );
    }
  }

  Widget _chipGroup({
    required String label,
    required List<String> options,
    required String selected,
    required ValueChanged<String> onSelected,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final option in options)
              ChoiceChip(
                label: Text(option),
                selected: selected == option,
                onSelected: (_) => onSelected(option),
              ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Hewan' : 'Tambah Hewan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameCtrl,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Nama hewan',
                  prefixIcon: Icon(Icons.pets),
                ),
                validator: (v) => (v == null || v.trim().length < 2)
                    ? 'Nama hewan minimal 2 karakter'
                    : null,
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: _chipGroup(
                  label: 'Jenis hewan',
                  options: _speciesOptions,
                  selected: _species,
                  onSelected: (v) => setState(() => _species = v),
                ),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: _chipGroup(
                  label: 'Jenis kelamin',
                  options: _genderOptions,
                  selected: _gender,
                  onSelected: (v) => setState(() => _gender = v),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ageCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Usia (tahun)',
                  prefixIcon: Icon(Icons.cake_outlined),
                ),
                validator: (v) {
                  final age = int.tryParse(v?.trim() ?? '');
                  if (age == null) return 'Usia wajib berupa angka';
                  if (age < 0 || age > 40) return 'Usia harus 0-40 tahun';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _weightCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Berat badan (kg)',
                  prefixIcon: Icon(Icons.monitor_weight_outlined),
                ),
                validator: (v) {
                  final w = double.tryParse(
                      (v ?? '').trim().replaceAll(',', '.'));
                  if (w == null) return 'Berat wajib berupa angka';
                  if (w <= 0 || w > 100) return 'Berat harus 0.1-100 kg';
                  return null;
                },
              ),
              const SizedBox(height: 16),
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
                    : Text(_isEdit ? 'Simpan Perubahan' : 'Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
