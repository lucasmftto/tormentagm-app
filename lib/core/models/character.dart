class Character {
  final String id;
  final String campaignId;
  final String playerName;
  final String characterName;
  final String race;
  final String characterClass;
  final int level;
  final int currentHp;
  final int maxHp;
  final int currentMp;
  final int maxMp;
  final int strength;
  final int dexterity;
  final int constitution;
  final int intelligence;
  final int wisdom;
  final int charisma;
  final int armorClass;
  final String alignment;
  final String? notes;

  const Character({
    required this.id,
    required this.campaignId,
    required this.playerName,
    required this.characterName,
    required this.race,
    required this.characterClass,
    required this.level,
    required this.currentHp,
    required this.maxHp,
    required this.currentMp,
    required this.maxMp,
    required this.strength,
    required this.dexterity,
    required this.constitution,
    required this.intelligence,
    required this.wisdom,
    required this.charisma,
    required this.armorClass,
    required this.alignment,
    this.notes,
  });

  factory Character.fromJson(Map<String, dynamic> json) => Character(
        id: json['id'] as String,
        campaignId: json['campaignId'] as String,
        playerName: json['playerName'] as String,
        characterName: json['characterName'] as String,
        race: json['race'] as String,
        characterClass: json['characterClass'] as String,
        level: json['level'] as int,
        currentHp: json['currentHp'] as int,
        maxHp: json['maxHp'] as int,
        currentMp: json['currentMp'] as int,
        maxMp: json['maxMp'] as int,
        strength: json['strength'] as int,
        dexterity: json['dexterity'] as int,
        constitution: json['constitution'] as int,
        intelligence: json['intelligence'] as int,
        wisdom: json['wisdom'] as int,
        charisma: json['charisma'] as int,
        armorClass: json['armorClass'] as int,
        alignment: json['alignment'] as String,
        notes: json['notes'] as String?,
      );

  Character copyWith({int? currentHp, int? currentMp}) => Character(
        id: id,
        campaignId: campaignId,
        playerName: playerName,
        characterName: characterName,
        race: race,
        characterClass: characterClass,
        level: level,
        currentHp: currentHp ?? this.currentHp,
        maxHp: maxHp,
        currentMp: currentMp ?? this.currentMp,
        maxMp: maxMp,
        strength: strength,
        dexterity: dexterity,
        constitution: constitution,
        intelligence: intelligence,
        wisdom: wisdom,
        charisma: charisma,
        armorClass: armorClass,
        alignment: alignment,
        notes: notes,
      );
}
