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

class ScheduleListScreen extends StatefulWidget {
  const ScheduleListScreen({super.key});

  @override
  State<ScheduleListScreen> createState() => _ScheduleListScreenState();
}

class _ScheduleListScreenState extends State<ScheduleListScreen> {
  static const String _all = 'Semua';
  String _typeFilter = _all;

  bool get _filtering => _typeFilter != _all;

  List<Schedule> _apply(List<Schedule> source) => _filtering
      ? source.where((s) => s.type == _typeFilter).toList()
      : source;

  Widget _list(
    BuildContext context,
    List<Schedule> data,
    AppUser user, {
    required String emptyTitle,
    required String emptyMessage,
  }) {
    if (data.isEmpty) {
      return EmptyView(
        icon: _filtering ? Icons.search_off : Icons.calendar_month,
        title: _filtering ? 'Tidak ada hasil' : emptyTitle,
        message:
            _filtering ? 'Tidak ada jadwal jenis $_typeFilter.' : emptyMessage,
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 4, bottom: 96),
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

  Widget _filterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          for (final type in [_all, ...Schedule.types])
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(type),
                selected: _typeFilter == type,
                onSelected: (_) => setState(() => _typeFilter = type),
              ),
            ),
        ],
      ),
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
              _apply(provider.upcoming),
              user,
              emptyTitle: 'Belum ada jadwal',
              emptyMessage: user.isOwner
                  ? 'Belum ada jadwal perawatan dari pelanggan.'
                  : 'Ketuk "Tambah Jadwal" untuk membuat jadwal perawatan.',
            ),
            _list(
              context,
              _apply(provider.history),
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
          if (provider.state == LoadState.loaded) _filterChips(),
          Expanded(child: body),
        ],
      ),
    );
  }
}
