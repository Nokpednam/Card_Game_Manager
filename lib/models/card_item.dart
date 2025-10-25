class CardItem {
  final int? id;
  final String name;
  final String type;
  final int power;
  final int defense;
  final String rarity;
  final int level;
  final String element;
  final String ability;
  final String imagePath;

  CardItem({
    this.id,
    required this.name,
    required this.type,
    required this.power,
    required this.defense,
    required this.rarity,
    required this.level,
    required this.element,
    required this.ability,
    required this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'power': power,
      'defense': defense,
      'rarity': rarity,
      'level': level,
      'ability': ability,
      'element': element,
      'imagePath': imagePath,
    };
  }

  factory CardItem.fromMap(Map<String, dynamic> map) {
    return CardItem(
      id: map['id'],
      name: map['name'] ?? '',
      type: map['type'] ?? '',
      power: map['power'] ?? 0,
      defense: map['defense'] ?? 0,
      rarity: map['rarity'] ?? 'Unknown',
      level: map['level'] ?? 0,
      element: map['element'] ?? '',
      ability: map['ability'] ?? '',
      imagePath: map['imagePath'] ?? '',
    );
  }
}
