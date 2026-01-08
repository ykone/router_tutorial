import 'package:flutter/material.dart';

class ForbiddenPage extends StatelessWidget {
  const ForbiddenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("403", style: TextStyle(color: Colors.red, fontSize: 30, fontWeight: FontWeight.bold),),
            Text("ACCÈS NON AUTORISÉ"),
          ],
        )
      ),
    );
  }
}
