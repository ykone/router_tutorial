import 'package:flutter/material.dart';
import 'package:router_tutorial/model/user_model.dart';

class AdminProfilePage extends StatelessWidget {

  const AdminProfilePage({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Profile Page'),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 80,
              child: Icon(Icons.person_outline, size: 80,),
            ),
            const SizedBox(height: 20,),
            Text(user.name,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10,),
            Text(user.email),
          ],
        ),
      ),
    );
  }
}
