import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/houses_model.dart';
import '../services/api_service.dart';
import '../controllers/auth_controller.dart';
import 'login_screen.dart';

class HousesScreen extends StatefulWidget {
  const HousesScreen({super.key});

  @override
  State<HousesScreen> createState() => _HousesScreenState();
}

class _HousesScreenState extends State<HousesScreen> {
  List<HousesModel> _houses = [];
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchHouses();
  }

  Future<void> _fetchHouses() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final data = await ApiService.fetchHouses();
      setState(() => _houses = data);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }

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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Houses'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _handleLogout,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 48,
                    color: theme.colorScheme.error,
                  ),
                  const SizedBox(height: 8),
                  Text('Gagal memuat data', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _fetchHouses,
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: _fetchHouses,
              child: ListView.builder(
                itemCount: _houses.length,
                itemBuilder: (context, index) {
                  final character = _houses[index];
                  return _CharacterTile(houses: character);
                },
              ),
            ),
    );
  }
}

class _CharacterTile extends StatelessWidget {
  final HousesModel houses;
  const _CharacterTile({required this.houses});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      //onTap: () => Get.to(() => CharacterDetailScreen(character: houses)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      // leading: CircleAvatar(
      //   radius: 28,
      //   backgroundImage: houses.emoji.isNotEmpty
      //       ? NetworkImage(houses.emoji)
      //       : null,
      //   backgroundColor: theme.colorScheme.primary.withOpacity(0.15),
      //   child: houses.emoji.isEmpty
      //       ? Icon(Icons.person, color: theme.colorScheme.primary)
      //       : null,
      // ),
      leading: Text(
        houses.emoji,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      title: Text(
        houses.house,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        houses.founder.isNotEmpty ? houses.founder : 'Unknown founder',
        style: theme.textTheme.bodySmall,
      ),
    );
  }
}
