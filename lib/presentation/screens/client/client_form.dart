import 'package:flutter/material.dart';
import '../../../data/models/client_model.dart';
import '../../../data/services/storage_service.dart';
import 'client_home.dart';

class ClientForm extends StatelessWidget {
  final name = TextEditingController();
  final age = TextEditingController();
  final gender = TextEditingController();

  void save(BuildContext context) async {
    final client = Client(
      name: name.text,
      age: age.text,
      gender: gender.text,
    );

    await StorageService.saveClient(client);

    Navigator.push(context,
        MaterialPageRoute(builder: (_) => ClientHome()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ma'lumot")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: name, decoration: InputDecoration(labelText: "Ism")),
            TextField(controller: age, decoration: InputDecoration(labelText: "Yosh")),
            TextField(controller: gender, decoration: InputDecoration(labelText: "Jins")),
            ElevatedButton(onPressed: () => save(context), child: Text("Saqlash"))
          ],
        ),
      ),
    );
  }
}