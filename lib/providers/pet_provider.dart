import 'package:flutter/foundation.dart';

import '../models/app_user.dart';
import '../models/pet.dart';
import '../services/database_service.dart';

enum LoadState { idle, loading, loaded, error }

class PetProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;

  List<Pet> _pets = [];
  LoadState _state = LoadState.idle;
  String? _error;

  List<Pet> get pets => List.unmodifiable(_pets);
  LoadState get state => _state;
  String? get error => _error;

  /// Pelanggan hanya memuat hewan miliknya, pemilik toko memuat semua hewan.
  Future<void> load(AppUser user) async {
    _state = LoadState.loading;
    _error = null;
    notifyListeners();
    try {
      _pets = await _db.getPets(ownerId: user.isOwner ? null : user.id);
      _state = LoadState.loaded;
    } catch (e) {
      _error = 'Gagal memuat data hewan: $e';
      _state = LoadState.error;
    }
    notifyListeners();
  }

  Future<bool> addPet(Pet pet, AppUser user) async {
    try {
      await _db.insertPet(pet);
      await load(user);
      return true;
    } catch (e) {
      _error = 'Gagal menyimpan hewan: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updatePet(Pet pet, AppUser user) async {
    try {
      await _db.updatePet(pet);
      await load(user);
      return true;
    } catch (e) {
      _error = 'Gagal mengubah hewan: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deletePet(Pet pet, AppUser user) async {
    try {
      await _db.deletePet(pet.id!);
      await load(user);
      return true;
    } catch (e) {
      _error = 'Gagal menghapus hewan: $e';
      notifyListeners();
      return false;
    }
  }

  void clear() {
    _pets = [];
    _state = LoadState.idle;
    _error = null;
    notifyListeners();
  }
}
