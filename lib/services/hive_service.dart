import 'package:hive_flutter/hive_flutter.dart';
import '../models/spell_model.dart';

class HiveService {
  static const String _favBox = 'favoriteSpells';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(_favBox);
  }

  static Box get _box => Hive.box(_favBox);

  static List<SpellModel> getFavorites() {
    return _box.values
        .map((e) => SpellModel.fromMap(e as Map))
        .toList();
  }

  static bool isFavorite(int index) {
    return _box.containsKey(index);
  }

  static Future<void> addFavorite(SpellModel spell) async {
    await _box.put(spell.index, spell.toMap());
  }

  static Future<void> removeFavorite(int index) async {
    await _box.delete(index);
  }

  static int getFavoriteCount() {
    return _box.length;
  }
}