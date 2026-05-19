import 'package:flutter/material.dart';
import 'scanner_screen.dart';

class AdminLogin extends StatelessWidget {
  final pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin")),
      body: Column(
        children: [
          TextField(controller: pass),
          ElevatedButton(
            onPressed: () {
              if (pass.text == "1234") {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => ScannerScreen()));
              }
            },
            child: Text("Kirish"),
          )
        ],
      ),
    );
  }
}