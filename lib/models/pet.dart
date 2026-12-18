class Pet {
  final int? id;
  final int ownerId;
  final String name;
  final String species; // Kucing, Anjing, dll.
  final String gender; // Jantan / Betina
  final int ageYears;
  final double weightKg;
  final String notes;

  const Pet({
    this.id,
    required this.ownerId,
    required this.name,
    required this.species,
    required this.gender,
    required this.ageYears,
    required this.weightKg,
    this.notes = '',
  });

  factory Pet.fromMap(Map<String, dynamic> map) => Pet(
        id: map['id'] as int?,
        ownerId: map['owner_id'] as int,
        name: map['name'] as String,
        species: map['species'] as String,
        gender: map['gender'] as String,
        ageYears: map['age_years'] as int,
        weightKg: (map['weight_kg'] as num).toDouble(),
        notes: (map['notes'] as String?) ?? '',
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'owner_id': ownerId,
        'name': name,
        'species': species,
        'gender': gender,
        'age_years': ageYears,
        'weight_kg': weightKg,
        'notes': notes,
      };
}
