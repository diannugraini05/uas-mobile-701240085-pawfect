class Schedule {
  static const List<String> types = ['Grooming', 'Mandi', 'Vaksinasi'];
  static const List<String> statuses = ['Terjadwal', 'Diproses', 'Selesai'];

  final int? id;
  final int petId;
  final String type;
  final DateTime dateTime;
  final String status;
  final String notes;

  const Schedule({
    this.id,
    required this.petId,
    required this.type,
    required this.dateTime,
    this.status = 'Terjadwal',
    this.notes = '',
  });

  factory Schedule.fromMap(Map<String, dynamic> map) => Schedule(
        id: map['id'] as int?,
        petId: map['pet_id'] as int,
        type: map['type'] as String,
        dateTime: DateTime.parse(map['date_time'] as String),
        status: map['status'] as String,
        notes: (map['notes'] as String?) ?? '',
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
