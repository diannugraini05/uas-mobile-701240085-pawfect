class Schedule {
  static const List<String> types = ['Grooming', 'Mandi', 'Vaksinasi'];
  static const List<String> statuses = ['Terjadwal', 'Diproses', 'Selesai'];
  static const String done = 'Selesai';

  final int? id;
  final int petId;
  final String type;
  final DateTime dateTime;
  final String status;
  final String notes;

  // Hanya terisi saat data diambil dengan JOIN (tidak disimpan ke tabel).
  final String? petName;
  final String? ownerName;

  const Schedule({
    this.id,
    required this.petId,
    required this.type,
    required this.dateTime,
    this.status = 'Terjadwal',
    this.notes = '',
    this.petName,
    this.ownerName,
  });

  Schedule copyWith({String? status}) => Schedule(
        id: id,
        petId: petId,
        type: type,
        dateTime: dateTime,
        status: status ?? this.status,
        notes: notes,
        petName: petName,
        ownerName: ownerName,
      );

  factory Schedule.fromMap(Map<String, dynamic> map) => Schedule(
        id: map['id'] as int?,
        petId: map['pet_id'] as int,
        type: map['type'] as String,
        dateTime: DateTime.parse(map['date_time'] as String),
        status: map['status'] as String,
        notes: (map['notes'] as String?) ?? '',
        petName: map['pet_name'] as String?,
        ownerName: map['owner_name'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'pet_id': petId,
        'type': type,
        'date_time': dateTime.toIso8601String(),
        'status': status,
        'notes': notes,
      };
}
