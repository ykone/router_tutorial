import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:router_tutorial/state_management/blocs/user/user_bloc.dart';
import 'package:router_tutorial/state_management/blocs/user/user_event.dart';
import 'package:router_tutorial/model/user_model.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Page'),),
      body: Center(
        child: Text("In login Page"),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    print('Wainting for login');
    Future.delayed(Duration(seconds: 3));
    print('logged successfully');
    context.read<AuthBloc>().add(
      LoginRequested(
        //User(id: '1', role: UserRole.admin, name: 'admin', email: 'admin@gmail.com'),
        User(id: '2', role: UserRole.user, name: 'user', email: 'user@gmail.com',
            permissions: {Permission.editSettings, Permission.viewProfile}),
      ),
    );
  }
}
