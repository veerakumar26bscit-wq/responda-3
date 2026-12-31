import 'package:material_ui/material_ui.dart';

class EmergencyContact {
  const EmergencyContact({
    required this.name,
    required this.number,
    required this.description,
    required this.icon,
    required this.accent,
  });

  final String name;
  final String number;
  final String description;
  final IconData icon;
  final Color accent;
}
