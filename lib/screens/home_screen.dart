import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/pet_provider.dart';
import '../providers/schedule_provider.dart';
import '../theme/app_theme.dart';
import 'pets/pet_form_screen.dart';
import 'pets/pet_list_screen.dart';
import 'profile_screen.dart';
import 'schedules/schedule_form_screen.dart';
import 'schedules/schedule_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = context.read<AuthProvider>().user;
      if (user != null) {
        context.read<PetProvider>().load(user);
        context.read<ScheduleProvider>().load(user);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    if (user == null) return const SizedBox.shrink();

    final titles = [
      'Pawfect',
      user.isOwner ? 'Semua Hewan' : 'Hewan Saya',
      'Jadwal Perawatan',
      'Profil',
    ];

    final showFab = !user.isOwner && (_index == 1 || _index == 2);

    return Scaffold(
      appBar: AppBar(title: Text(titles[_index])),
      body: IndexedStack(
        index: _index,
        children: [
          _DashboardTab(onGoTo: (i) => setState(() => _index = i)),
          const PetListScreen(),
          const ScheduleListScreen(),
          const ProfileScreen(),
        ],
      ),
      floatingActionButton: showFab
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => _index == 1
                      ? const PetFormScreen()
                      : const ScheduleFormScreen(),
                ),
              ),
              backgroundColor: AppTheme.pink,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: Text(_index == 1 ? 'Tambah Hewan' : 'Tambah Jadwal'),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        indicatorColor: const Color(0xFFFFD6E2),
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Beranda'),
          NavigationDestination(
              icon: Icon(Icons.pets_outlined),
              selectedIcon: Icon(Icons.pets),
              label: 'Hewan'),
          NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined),
              selectedIcon: Icon(Icons.calendar_month),
              label: 'Jadwal'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profil'),
        ],
      ),
    );
  }
}

class _DashboardTab extends StatelessWidget {
  final void Function(int index) onGoTo;

  const _DashboardTab({required this.onGoTo});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final pets = context.watch<PetProvider>();
    final schedules = context.watch<ScheduleProvider>();
    if (user == null) return const SizedBox.shrink();

    final petCount =
        pets.state == LoadState.loaded ? '${pets.pets.length} hewan' : '-';
    final scheduleCount = schedules.state == LoadState.loaded
        ? '${schedules.upcoming.length} jadwal aktif'
        : '-';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.pink,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, ${user.name}!',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                user.isOwner
                    ? 'Kelola perawatan hewan pelanggan dengan penuh kasih'
                    : 'Rawat hewan kesayanganmu dengan penuh kasih',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Menu Utama',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _MenuCard(
                icon: Icons.pets,
                label: user.isOwner ? 'Semua Hewan' : 'Profil Hewan',
                caption: petCount,
                onTap: () => onGoTo(1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _MenuCard(
                icon: Icons.calendar_month,
                label: 'Jadwal Perawatan',
                caption: scheduleCount,
                onTap: () => onGoTo(2),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String caption;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.label,
    required this.caption,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
          child: Column(
            children: [
              Icon(icon, size: 40, color: AppTheme.pink),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(caption, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
