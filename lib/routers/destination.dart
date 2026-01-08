
import 'package:flutter/material.dart';

class Destination {

  const Destination({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

const destinationsClient = [
  Destination(label: 'Home', icon: Icons.home_outlined),
  Destination(label: 'Explore', icon: Icons.search),
  Destination(label: 'Settings', icon: Icons.settings_outlined),
];

const destinationsAdmin = [
  Destination(label: 'Dashboard', icon: Icons.dashboard),
  Destination(label: 'Clients', icon: Icons.people_outline),
  Destination(label: 'Settings', icon: Icons.settings_outlined),
];