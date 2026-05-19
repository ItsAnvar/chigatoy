import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';
import 'client/client_form.dart';
import 'admin/admin_login.dart';

class RoleScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Restaurant App 🍽", style: TextStyle(fontSize: 28)),

            CustomButton(
              text: "Mijoz",
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => ClientForm()));
              },
            ),

            CustomButton(
              text: "Admin",
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => AdminLogin()));
              },
            ),
          ],
        ),
      ),
    );
  }
}