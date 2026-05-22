import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/spell_controller.dart';
import '../models/spell_model.dart';
import 'login_screen.dart';
import 'favorite_spell_screen.dart';

class SpellScreen extends StatelessWidget {
  const SpellScreen({super.key});

  Future<void> _handleLogout() async {
    final auth = Get.find<AuthController>();
    await auth.logout();
    Get.snackbar(
      'Success!',
      'Logged out Successfully',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );
    await Future.delayed(const Duration(milliseconds: 600));
    Get.offAll(() => const LoginScreen());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spellController = Get.find<SpellController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Spells Gallery'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            tooltip: 'Favorite Spells',
            onPressed: () => Get.to(() => const FavoriteSpellScreen()),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _handleLogout,
          ),
        ],
      ),
      body: Obx(() {
        if (spellController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (spellController.spells.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.auto_fix_high,
                    size: 48, color: theme.colorScheme.error),
                const SizedBox(height: 8),
                const Text('Gagal memuat data spell'),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: spellController.fetchSpells,
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: spellController.spells.length,
          itemBuilder: (context, index) {
            final spell = spellController.spells[index];
            return _SpellTile(spell: spell);
          },
        );
      }),
    );
  }
}

class _SpellTile extends StatelessWidget {
  final SpellModel spell;
  const _SpellTile({required this.spell});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spellController = Get.find<SpellController>();

    return GetBuilder<SpellController>(
      builder: (_) {
        final isFav = spellController.isFavorite(spell.index);
        return ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: theme.colorScheme.primary.withOpacity(0.1),
            ),
            child: spell.image.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      spell.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.auto_fix_high,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  )
                : Icon(Icons.auto_fix_high,
                    color: theme.colorScheme.primary),
          ),
          title: Text(
            spell.spell,
            style: theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            spell.use,
            style: theme.textTheme.bodySmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : null,
            ),
            onPressed: () => spellController.toggleFavorite(spell),
          ),
        );
      },
    );
  }
}