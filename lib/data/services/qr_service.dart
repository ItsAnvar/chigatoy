import '../models/client_model.dart';

class QRService {
  static String generate(Client client) {
    return "restaurant://client/${client.name}|${client.age}|${client.gender}";
  }

  static Client parse(String code) {
    final data = code.replaceFirst("restaurant://client/", "");
    final parts = data.split("|");

    return Client(
      name: parts[0],
      age: parts[1],
      gender: parts[2],
    );
  }
}