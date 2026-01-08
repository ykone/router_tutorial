import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:router_tutorial/routers/destination.dart';

class LayoutScaffoldClient extends StatelessWidget {
  // const LayoutScaffold({super.key, required this.navigationShell});
  const LayoutScaffoldClient({
    Key? key,
    required this.navigationShell}) : super(key: key ?? const ValueKey<String>('LayoutScaffoldClient'));

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: navigationShell.goBranch,
          indicatorColor: Theme.of(context).primaryColor,
          destinations: destinationsClient.map(
              (destination) => NavigationDestination(
                  icon: Icon(destination.icon),
                  label: destination.label,
                selectedIcon: Icon(destination.icon, color: Colors.white,),
              ),
          ).toList(),
      ),
    );
  }
}

