import 'package:flutter/foundation.dart';

import '../models/app_user.dart';
import '../models/schedule.dart';
import '../services/database_service.dart';
import 'pet_provider.dart' show LoadState;

class ScheduleProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;

  List<Schedule> _items = [];
  LoadState _state = LoadState.idle;
  String? _error;

  List<Schedule> get items => List.unmodifiable(_items);
  LoadState get state => _state;
  String? get error => _error;

  /// Jadwal yang belum selesai, urut dari yang terdekat.
  List<Schedule> get upcoming =>
      _items.where((s) => s.status != Schedule.done).toList();

  /// Riwayat (status selesai), yang terbaru di atas.
  List<Schedule> get history =>
      _items.where((s) => s.status == Schedule.done).toList().reversed.toList();

  Future<void> load(AppUser user) async {
    _state = LoadState.loading;
    _error = null;
    notifyListeners();
    try {
      _items = await _db.getSchedulesDetailed(
        ownerId: user.isOwner ? null : user.id,
      );
      _state = LoadState.loaded;
    } catch (e) {
      _error = 'Gagal memuat jadwal: $e';
      _state = LoadState.error;
    }
    notifyListeners();
  }

  Future<bool> addSchedule(Schedule schedule, AppUser user) async {
    try {
      await _db.insertSchedule(schedule);
      await load(user);
      return true;
    } catch (e) {
      _error = 'Gagal menyimpan jadwal: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateStatus(
      Schedule schedule, String status, AppUser user) async {
    try {
      await _db.updateSchedule(schedule.copyWith(status: status));
      await load(user);
      return true;
    } catch (e) {
      _error = 'Gagal mengubah status: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteSchedule(Schedule schedule, AppUser user) async {
    try {
      await _db.deleteSchedule(schedule.id!);
      await load(user);
      return true;
    } catch (e) {
      _error = 'Gagal menghapus jadwal: $e';
      notifyListeners();
      return false;
    }
  }

  void clear() {
    _items = [];
    _state = LoadState.idle;
    _error = null;
    notifyListeners();
  }
}
