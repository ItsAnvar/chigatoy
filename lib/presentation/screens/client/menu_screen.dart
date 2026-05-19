import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  final menu = [
    {"name": "Burger", "price": "25 000"},
    {"name": "Pizza", "price": "40 000"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Menu")),
      body: ListView.builder(
        itemCount: menu.length,
        itemBuilder: (_, i) {
          return ListTile(
            title: Text(menu[i]["name"]!),
            trailing: Text(menu[i]["price"]!),
          );
        },
      ),
    );
  }
}