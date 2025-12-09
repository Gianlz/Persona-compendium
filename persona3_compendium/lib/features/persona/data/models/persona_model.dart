/// Model representing a Persona from the compendium.
class PersonaModel {
  final int id;
  final String name;
  final String arcana;
  final int level;
  final String? description;
  final String? image;
  final int strength;
  final int magic;
  final int endurance;
  final int agility;
  final int luck;
  final List<String> weak;
  final List<String> resists;
  final List<String> reflects;
  final List<String> absorbs;
  final List<String> nullifies;

  const PersonaModel({
    required this.id,
    required this.name,
    required this.arcana,
    required this.level,
    this.description,
    this.image,
    this.strength = 0,
    this.magic = 0,
    this.endurance = 0,
    this.agility = 0,
    this.luck = 0,
    this.weak = const <String>[],
    this.resists = const <String>[],
    this.reflects = const <String>[],
    this.absorbs = const <String>[],
    this.nullifies = const <String>[],
  });

  factory PersonaModel.fromJson(Map<String, Object?> json) {
    return PersonaModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      arcana: json['arcana'] as String? ?? '',
      level: json['level'] as int? ?? 0,
      description: json['description'] as String?,
      image: json['image'] as String?,
      strength: json['strength'] as int? ?? 0,
      magic: json['magic'] as int? ?? 0,
      endurance: json['endurance'] as int? ?? 0,
      agility: json['agility'] as int? ?? 0,
      luck: json['luck'] as int? ?? 0,
      weak: _parseStringList(json['weak']),
      resists: _parseStringList(json['resists']),
      reflects: _parseStringList(json['reflects']),
      absorbs: _parseStringList(json['absorbs']),
      nullifies: _parseStringList(json['nullifies']),
    );
  }

  static List<String> _parseStringList(Object? data) {
    if (data is List<Object?>) {
      return data.whereType<String>().toList();
    }
    return <String>[];
  }

  Map<String, int> get stats => <String, int>{
        'STR': strength,
        'MAG': magic,
        'END': endurance,
        'AGI': agility,
        'LUK': luck,
      };

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'id': id,
      'name': name,
      'arcana': arcana,
      'level': level,
      'description': description,
      'image': image,
      'strength': strength,
      'magic': magic,
      'endurance': endurance,
      'agility': agility,
      'luck': luck,
      'weak': weak,
      'resists': resists,
      'reflects': reflects,
      'absorbs': absorbs,
      'nullifies': nullifies,
    };
  }

  PersonaModel copyWith({
    int? id,
    String? name,
    String? arcana,
    int? level,
    String? description,
    String? image,
    int? strength,
    int? magic,
    int? endurance,
    int? agility,
    int? luck,
    List<String>? weak,
    List<String>? resists,
    List<String>? reflects,
    List<String>? absorbs,
    List<String>? nullifies,
  }) {
    return PersonaModel(
      id: id ?? this.id,
      name: name ?? this.name,
      arcana: arcana ?? this.arcana,
      level: level ?? this.level,
      description: description ?? this.description,
      image: image ?? this.image,
      strength: strength ?? this.strength,
      magic: magic ?? this.magic,
      endurance: endurance ?? this.endurance,
      agility: agility ?? this.agility,
      luck: luck ?? this.luck,
      weak: weak ?? this.weak,
      resists: resists ?? this.resists,
      reflects: reflects ?? this.reflects,
      absorbs: absorbs ?? this.absorbs,
      nullifies: nullifies ?? this.nullifies,
    );
  }
}
