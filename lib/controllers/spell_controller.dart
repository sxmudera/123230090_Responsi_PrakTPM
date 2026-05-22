import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/spell_model.dart';
import '../services/api_service.dart';
import '../services/hive_service.dart';

class SpellController extends GetxController {
  final RxList<SpellModel> spells = <SpellModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxList<SpellModel> favorites = <SpellModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchSpells();
    loadFavorites();
  }

  Future<void> fetchSpells() async {
    isLoading.value = true;
    try {
      spells.value = await ApiService.fetchSpells();
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat data spell');
    } finally {
      isLoading.value = false;
    }
  }

  void loadFavorites() {
    favorites.value = HiveService.getFavorites();
  }

  bool isFavorite(int index) {
    return HiveService.isFavorite(index);
  }

  Future<void> toggleFavorite(SpellModel spell) async {
    if (isFavorite(spell.index)) {
      await HiveService.removeFavorite(spell.index);
      loadFavorites();
      update();
      Get.snackbar(
        'Removed',
        '${spell.spell} removed from the list!',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    } else {
      await HiveService.addFavorite(spell);
      loadFavorites();
      update();
      Get.snackbar(
        'Add!',
        '${spell.spell} successfully added to fav list!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  Future<void> removeFavorite(SpellModel spell) async {
    await HiveService.removeFavorite(spell.index);
    loadFavorites();
    update();
  }

  int get favoriteCount => HiveService.getFavoriteCount();
}