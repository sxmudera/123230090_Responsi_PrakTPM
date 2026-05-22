import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';
import '../services/notification_service.dart';
import '../models/spell_model.dart';

class FavoriteSpellScreen extends StatelessWidget {
  const FavoriteSpellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spellController = Get.find<SpellController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Spell'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: GetBuilder<SpellController>(
        builder: (_) {
          final favorites = spellController.favorites;
          if (favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border,
                      size: 64,
                      color: theme.colorScheme.onSurface.withOpacity(0.3)),
                  const SizedBox(height: 12),
                  Text(
                    'Belum ada spell favorit',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color:
                          theme.colorScheme.onSurface.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final spell = favorites[index];
              return _FavoriteSpellTile(
                spell: spell,
                onDelete: () async {
                  await spellController.removeFavorite(spell);
                  await NotificationService.showDeleteNotification(
                      spell.spell);
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _FavoriteSpellTile extends StatelessWidget {
  final SpellModel spell;
  final VoidCallback onDelete;

  const _FavoriteSpellTile({
    required this.spell,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
        icon: Icon(Icons.delete, color: theme.colorScheme.error),
        onPressed: onDelete,
      ),
    );
  }
}