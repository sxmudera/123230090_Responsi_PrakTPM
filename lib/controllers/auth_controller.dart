import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  static const String _keyLoggedIn = 'isLoggedIn';
  static const String _keyUsername = 'username';

  static const String _validPassword = '123230090';

  final RxBool isLoggedIn = false.obs;
  final RxString username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool(_keyLoggedIn) ?? false;
    username.value = prefs.getString(_keyUsername) ?? '';
  }

  Future<bool> login(String inputUsername, String inputPassword) async {
    if (inputUsername.isNotEmpty && inputPassword == _validPassword) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_keyLoggedIn, true);
      await prefs.setString(_keyUsername, inputUsername);
      isLoggedIn.value = true;
      username.value = inputUsername;
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, false);
    isLoggedIn.value = false;
    username.value = '';
  }

  String getUser() {
    return username.value;
  }
}
