import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/pet_provider.dart';
import '../../widgets/pet_card.dart';
import '../../widgets/state_views.dart';
import 'pet_detail_screen.dart';

class PetListScreen extends StatefulWidget {
  const PetListScreen({super.key});

  @override
  State<PetListScreen> createState() => _PetListScreenState();
}

class _PetListScreenState extends State<PetListScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PetProvider>();
    final user = context.watch<AuthProvider>().user;
    if (user == null) return const SizedBox.shrink();

    switch (provider.state) {
      case LoadState.idle:
      case LoadState.loading:
        return const Center(child: CircularProgressIndicator());
      case LoadState.error:
        return ErrorView(
          message: provider.error ?? 'Terjadi kesalahan',
          onRetry: () => context.read<PetProvider>().load(user),
        );
      case LoadState.loaded:
        {
          if (provider.pets.isEmpty) {
            return EmptyView(
              icon: Icons.pets,
              title: 'Belum ada hewan',
              message: user.isOwner
                  ? 'Belum ada pelanggan yang menambahkan hewan.'
                  : 'Ketuk tombol "Tambah Hewan" untuk menambahkan hewan peliharaanmu.',
            );
          }

          final q = _query.toLowerCase();
          final shown = q.isEmpty
              ? provider.pets
              : provider.pets
                  .where((p) =>
                      p.name.toLowerCase().contains(q) ||
                      p.species.toLowerCase().contains(q))
                  .toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (v) => setState(() => _query = v.trim()),
                  decoration: InputDecoration(
                    hintText: 'Cari nama atau jenis hewan',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
              ),
              Expanded(
                child: shown.isEmpty
                    ? EmptyView(
                        icon: Icons.search_off,
                        title: 'Tidak ditemukan',
                        message: 'Tidak ada hewan dengan kata kunci "$_query".',
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(top: 8, bottom: 96),
                        itemCount: shown.length,
                        itemBuilder: (context, i) {
                          final pet = shown[i];
                          return PetCard(
                            pet: pet,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PetDetailScreen(pet: pet),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        }
    }
  }
}
