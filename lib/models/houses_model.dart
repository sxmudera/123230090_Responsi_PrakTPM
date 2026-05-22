class HousesModel {
  final int index;
  final String house;
  final String emoji;
  final String founder;

  HousesModel({
    required this.index,
    required this.house,
    required this.emoji,
    required this.founder,
  });

  factory HousesModel.fromJson(Map<String, dynamic> json) {
    return HousesModel(
      index: json['index'] ?? 0,
      house: json['house'] ?? '',
      emoji: json['emoji'] ?? '',
      founder: json['founder'] ?? '',
    );
  }
}
