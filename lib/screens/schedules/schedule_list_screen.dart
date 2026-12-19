import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/app_user.dart';
import '../../models/schedule.dart';
import '../../providers/auth_provider.dart';
import '../../providers/pet_provider.dart' show LoadState;
import '../../providers/schedule_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/schedule_card.dart';
import '../../widgets/state_views.dart';
import 'schedule_detail_screen.dart';

class ScheduleListScreen extends StatelessWidget {
  const ScheduleListScreen({super.key});

  Widget _list(
    BuildContext context,
    List<Schedule> data,
    AppUser user, {
    required String emptyTitle,
    required String emptyMessage,
  }) {
    if (data.isEmpty) {
      return EmptyView(
        icon: Icons.calendar_month,
        title: emptyTitle,
        message: emptyMessage,
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 96),
      itemCount: data.length,
      itemBuilder: (context, i) {
        final item = data[i];
        return ScheduleCard(
          schedule: item,
          showOwner: user.isOwner,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ScheduleDetailScreen(schedule: item),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ScheduleProvider>();
    final user = context.watch<AuthProvider>().user;
    if (user == null) return const SizedBox.shrink();

    Widget body;
    switch (provider.state) {
      case LoadState.idle:
      case LoadState.loading:
        body = const Center(child: CircularProgressIndicator());
        break;
      case LoadState.error:
        body = ErrorView(
          message: provider.error ?? 'Terjadi kesalahan',
          onRetry: () => context.read<ScheduleProvider>().load(user),
        );
        break;
      case LoadState.loaded:
        body = TabBarView(
          children: [
            _list(
              context,
              provider.upcoming,
              user,
              emptyTitle: 'Belum ada jadwal',
              emptyMessage: user.isOwner
                  ? 'Belum ada jadwal perawatan dari pelanggan.'
                  : 'Ketuk "Tambah Jadwal" untuk membuat jadwal perawatan.',
            ),
            _list(
              context,
              provider.history,
              user,
              emptyTitle: 'Belum ada riwayat',
              emptyMessage:
                  'Perawatan yang sudah selesai akan muncul di sini.',
            ),
          ],
        );
        break;
    }

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            labelColor: AppTheme.pink,
            indicatorColor: AppTheme.pink,
            tabs: [Tab(text: 'Jadwal'), Tab(text: 'Riwayat')],
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}
