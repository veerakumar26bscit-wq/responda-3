import 'package:material_ui/material_ui.dart';

class LegalModule {
  const LegalModule({
    required this.title,
    required this.summary,
    required this.keyPoints,
    required this.officialReference,
    required this.icon,
    required this.accent,
  });

  final String title;
  final String summary;
  final List<String> keyPoints;
  final String officialReference;
  final IconData icon;
  final Color accent;
}
