import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/houses_model.dart';
import '../models/spell_model.dart';

class ApiService {
  static const String _baseUrl = 'https://potterapi-fedeperin.vercel.app/en';
  static const Duration _timeout = Duration(seconds: 15);

  static Future<List<HousesModel>> fetchHouses() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/houses'))
          .timeout(_timeout);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => HousesModel.fromJson(json)).toList();
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Tidak ada koneksi internet');
    } on HttpException {
      throw Exception('Gagal menghubungi server');
    } catch (e) {
      throw Exception('Gagal memuat karakter: $e');
    }
  }

  static Future<List<SpellModel>> fetchSpells() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/spells'))
          .timeout(_timeout);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => SpellModel.fromJson(json)).toList();
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Tidak ada koneksi internet');
    } on HttpException {
      throw Exception('Gagal menghubungi server');
    } catch (e) {
      throw Exception('Gagal memuat spell: $e');
    }
  }
}
