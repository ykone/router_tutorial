import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:router_tutorial/routers/routes.dart';
import 'package:router_tutorial/state_management/blocs/user/user_bloc.dart';
import 'package:router_tutorial/state_management/blocs/user/user_event.dart';
import 'package:router_tutorial/model/user_model.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {

    final user = User(id: '2', role: UserRole.user, name: 'Yacouba Adama KONE', email: 'ykone@amsilagroupe.com',
        permissions: {Permission.editSettings, Permission.viewProfile});

    return Scaffold(
      appBar: AppBar(title: const Text('Settings Page'),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('This is Settings Page', style: TextStyle(fontSize: 20.0),),
            const SizedBox(height: 20,),
            FilledButton(
                onPressed: () => context.push(Routes.nestedProfilePage, extra: user),
                child: const Text('View Profile Page')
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
