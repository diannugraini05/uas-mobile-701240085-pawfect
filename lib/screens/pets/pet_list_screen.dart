import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/pet_provider.dart';
import '../../widgets/pet_card.dart';
import '../../widgets/state_views.dart';
import 'pet_detail_screen.dart';

class PetListScreen extends StatelessWidget {
  const PetListScreen({super.key});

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
        if (provider.pets.isEmpty) {
          return EmptyView(
            icon: Icons.pets,
            title: 'Belum ada hewan',
            message: user.isOwner
                ? 'Belum ada pelanggan yang menambahkan hewan.'
                : 'Ketuk tombol "Tambah Hewan" untuk menambahkan hewan peliharaanmu.',
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 96),
          itemCount: provider.pets.length,
          itemBuilder: (context, i) {
            final pet = provider.pets[i];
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
        );
    }
  }
}
