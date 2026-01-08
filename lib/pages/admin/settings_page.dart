import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:router_tutorial/routers/routes.dart';
import 'package:router_tutorial/state_management/blocs/user/user_bloc.dart';
import 'package:router_tutorial/state_management/blocs/user/user_event.dart';
import 'package:router_tutorial/model/user_model.dart';

class AdminSettingsPage extends StatelessWidget {
  const AdminSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {

    final user = User(id: '1', role: UserRole.admin, name: 'Yacouba Adama KONE Admin', email: 'admin@amsilagroupe.com',
        permissions: {Permission.editSettings, Permission.viewProfile, Permission.manageUsers});

    return Scaffold(
      appBar: AppBar(title: const Text('Admin ettings Page'),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('This is Settings Page', style: TextStyle(fontSize: 20.0),),
            const SizedBox(height: 20,),
            FilledButton(
                onPressed: () => context.push(Routes.adminNestedProfilePage, extra: user),
                child: const Text('View Admin Profile Page')
            ),
            const SizedBox(height: 20,),
            FilledButton(
                onPressed: () => context.read<AuthBloc>().add(LogoutRequested()),
                child: const Text('Logout')
            ),
          ],
        ),
      ),
    );
  }
}
