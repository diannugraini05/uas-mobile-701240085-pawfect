import 'package:flutter_test/flutter_test.dart';
import 'package:pawfect/models/pet.dart';
import 'package:pawfect/models/schedule.dart';

void main() {
  test('Pet: toMap dan fromMap menghasilkan data yang sama', () {
    const pet = Pet(
      id: 1,
      ownerId: 2,
      name: 'Moni',
      species: 'Kucing',
      gender: 'Jantan',
      ageYears: 2,
      weightKg: 3.0,
      notes: 'Sehat',
    );

    final copy = Pet.fromMap(pet.toMap());

    expect(copy.id, 1);
    expect(copy.ownerId, 2);
    expect(copy.name, 'Moni');
    expect(copy.species, 'Kucing');
    expect(copy.ageYears, 2);
    expect(copy.weightKg, 3.0);
    expect(copy.notes, 'Sehat');
  });

  test('Schedule: fromMap membaca tanggal dan nama hasil JOIN', () {
    final schedule = Schedule.fromMap({
      'id': 1,
      'pet_id': 1,
      'type': 'Grooming',
      'date_time': '2026-12-21T10:20:00.000',
      'status': 'Terjadwal',
      'notes': '',
      'pet_name': 'Moni',
      'owner_name': 'Khoirul',
    });

    expect(schedule.dateTime.year, 2026);
    expect(schedule.dateTime.month, 12);
    expect(schedule.petName, 'Moni');
    expect(schedule.ownerName, 'Khoirul');
  });

  test('Schedule: copyWith hanya mengubah status', () {
    final schedule = Schedule(
      id: 1,
      petId: 1,
      type: 'Mandi',
      dateTime: DateTime(2026, 12, 22, 9),
    );

    final done = schedule.copyWith(status: Schedule.done);

    expect(done.status, 'Selesai');
    expect(done.type, 'Mandi');
    expect(schedule.status, 'Terjadwal');
  });
}
