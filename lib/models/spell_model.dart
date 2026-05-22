class SpellModel {
  final int index;
  final String spell;
  final String use;
  final String image;

  SpellModel({
    required this.index,
    required this.spell,
    required this.use,
    required this.image,
  });

  factory SpellModel.fromJson(Map<String, dynamic> json) {
    return SpellModel(
      index: json['index'] ?? 0,
      spell: json['spell'] ?? '',
      use: json['use'] ?? '',
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'index': index,
      'spell': spell,
      'use': use,
      'image': image,
    };
  }

  factory SpellModel.fromMap(Map map) {
    return SpellModel(
      index: map['index'] ?? 0,
      spell: map['spell'] ?? '',
      use: map['use'] ?? '',
      image: map['image'] ?? '',
    );
  }
}