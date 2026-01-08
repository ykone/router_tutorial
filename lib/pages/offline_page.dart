import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:router_tutorial/state_management/blocs/connectivity/connectivity_bloc.dart';

class OfflinePage extends StatelessWidget {

  const OfflinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off, size: 80),
            SizedBox(height: 16),
            Text("Pas de connexion Internet"),
            const SizedBox(height: 20),
            BlocBuilder<ConnectivityBloc, ConnectivityState>(
              builder: (context, state) {
                final isLoading = state is ConnectivityChecking;

                return ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () => context
                      .read<ConnectivityBloc>()
                      .add(ConnectivityRetryRequested()),
                  child: isLoading
                      ? const CircularProgressIndicator()
                      : const Text('Réessayer'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
