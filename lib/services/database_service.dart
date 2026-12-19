import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/app_user.dart';
import '../models/pet.dart';
import '../models/schedule.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  Database? _db;

  Future<Database> get database async {
    _db ??= await _open();
    return _db!;
  }

  static String hashPassword(String password) =>
      sha256.convert(utf8.encode(password)).toString();

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), 'pawfect.db');
    return openDatabase(
      path,
      version: 1,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        phone TEXT NOT NULL,
        password_hash TEXT NOT NULL,
        role TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE pets (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        owner_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        species TEXT NOT NULL,
        gender TEXT NOT NULL,
        age_years INTEGER NOT NULL,
        weight_kg REAL NOT NULL,
        notes TEXT,
        FOREIGN KEY (owner_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');
    await db.execute('''
      CREATE TABLE schedules (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        pet_id INTEGER NOT NULL,
        type TEXT NOT NULL,
        date_time TEXT NOT NULL,
        status TEXT NOT NULL,
        notes TEXT,
        FOREIGN KEY (pet_id) REFERENCES pets (id) ON DELETE CASCADE
      )
    ''');

    // Akun pemilik toko (seed) untuk akun uji dosen.
    await db.insert('users', {
      'name': 'Pemilik Pawfect',
      'email': 'toko@pawfect.com',
      'phone': '081234567890',
      'password_hash': hashPassword('toko123'),
      'role': AppUser.roleOwner,
    });
  }

  // ---------- Users ----------

  Future<AppUser?> login(String email, String password) async {
    final db = await database;
    final rows = await db.query(
      'users',
      where: 'email = ? AND password_hash = ?',
      whereArgs: [email.toLowerCase(), hashPassword(password)],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return AppUser.fromMap(rows.first);
  }

  Future<bool> emailExists(String email) async {
    final db = await database;
    final rows = await db.query(
      'users',
      columns: ['id'],
      where: 'email = ?',
      whereArgs: [email.toLowerCase()],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  Future<AppUser> registerCustomer({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final db = await database;
    final id = await db.insert('users', {
      'name': name,
      'email': email.toLowerCase(),
      'phone': phone,
      'password_hash': hashPassword(password),
      'role': AppUser.roleCustomer,
    });
    return AppUser(
      id: id,
      name: name,
      email: email.toLowerCase(),
      phone: phone,
      role: AppUser.roleCustomer,
    );
  }

  // ---------- Pets (CRUD) ----------

  Future<List<Pet>> getPets({int? ownerId}) async {
    final db = await database;
    final rows = await db.query(
      'pets',
      where: ownerId == null ? null : 'owner_id = ?',
      whereArgs: ownerId == null ? null : [ownerId],
      orderBy: 'name ASC',
    );
    return rows.map(Pet.fromMap).toList();
  }

  Future<int> insertPet(Pet pet) async {
    final db = await database;
    return db.insert('pets', pet.toMap()..remove('id'));
  }

  Future<int> updatePet(Pet pet) async {
    final db = await database;
    return db.update('pets', pet.toMap(),
        where: 'id = ?', whereArgs: [pet.id]);
  }

  Future<int> deletePet(int id) async {
    final db = await database;
    return db.delete('pets', where: 'id = ?', whereArgs: [id]);
  }

  // ---------- Schedules (CRUD) ----------

  Future<List<Schedule>> getSchedules({int? petId}) async {
    final db = await database;
    final rows = await db.query(
      'schedules',
      where: petId == null ? null : 'pet_id = ?',
      whereArgs: petId == null ? null : [petId],
      orderBy: 'date_time ASC',
    );
    return rows.map(Schedule.fromMap).toList();
  }

  /// Jadwal beserta nama hewan dan nama pemilik (JOIN).
  /// [ownerId] null = semua jadwal (untuk pemilik toko).
  Future<List<Schedule>> getSchedulesDetailed({int? ownerId}) async {
    final db = await database;
    final where = ownerId == null ? '' : 'WHERE p.owner_id = ?';
    final args = ownerId == null ? <Object?>[] : <Object?>[ownerId];
    final rows = await db.rawQuery('''
      SELECT s.*, p.name AS pet_name, u.name AS owner_name
      FROM schedules s
      JOIN pets p ON p.id = s.pet_id
      JOIN users u ON u.id = p.owner_id
      $where
      ORDER BY s.date_time ASC
    ''', args);
    return rows.map(Schedule.fromMap).toList();
  }

  Future<int> insertSchedule(Schedule s) async {
    final db = await database;
    return db.insert('schedules', s.toMap()..remove('id'));
  }

  Future<int> updateSchedule(Schedule s) async {
    final db = await database;
    return db.update('schedules', s.toMap(),
        where: 'id = ?', whereArgs: [s.id]);
  }

  Future<int> deleteSchedule(int id) async {
    final db = await database;
    return db.delete('schedules', where: 'id = ?', whereArgs: [id]);
  }
}
