import 'package:flutter/material.dart';
import 'menu_screen.dart';
import 'qr_screen.dart';

class ClientHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Restaurant")),
      body: Column(
        children: [
          ElevatedButton(
            child: Text("Menu"),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => MenuScreen()));
            },
          ),
          ElevatedButton(
            child: Text("QR Code"),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => QRScreen()));
            },
          ),
        ],
      ),
    );
  }
}