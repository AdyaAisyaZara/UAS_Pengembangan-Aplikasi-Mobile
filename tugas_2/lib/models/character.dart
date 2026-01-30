class Character {
  final String id;
  final String name;
  final List<String> alternateNames;
  final String species;
  final String gender;
  final String house;
  final String dateOfBirth;
  final int yearOfBirth;
  final bool wizard;
  final String ancestry;
  final String eyeColour;
  final String hairColour;
  final String imageUrl;

  Character({
    required this.id,
    required this.name,
    required this.alternateNames,
    required this.species,
    required this.gender,
    required this.house,
    required this.dateOfBirth,
    required this.yearOfBirth,
    required this.wizard,
    required this.ancestry,
    required this.eyeColour,
    required this.hairColour,
    required this.imageUrl,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      name: json['name'],
      alternateNames:
          List<String>.from(json['alternate_names'] ?? []),
      species: json['species'] ?? '-',
      gender: json['gender'] ?? '-',
      house: json['house'] ?? '-',
      dateOfBirth: json['dateOfBirth'] ?? '-',
      yearOfBirth: json['yearOfBirth'] ?? 0,
      wizard: json['wizard'] ?? false,
      ancestry: json['ancestry'] ?? '-',
      eyeColour: json['eyeColour'] ?? '-',
      hairColour: json['hairColour'] ?? '-',
      imageUrl: json['image'] ?? '',
    );
  }
}
