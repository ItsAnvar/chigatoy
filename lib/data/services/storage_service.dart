import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/client_model.dart';

class StorageService {
  static Future saveClient(Client client) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("client", jsonEncode(client.toJson()));
  }

  static Future<Client?> getClient() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("client");

    if (data == null) return null;

    return Client.fromJson(jsonDecode(data));
  }
}