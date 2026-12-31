import 'package:material_ui/material_ui.dart';

class RespondaLogo extends StatelessWidget {
  const RespondaLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [scheme.primary, scheme.tertiary],
        ),
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: 0.28),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.shield_outlined,
            size: size * 0.62,
            color: scheme.onPrimary.withValues(alpha: 0.92),
          ),
          Icon(
            Icons.gavel_rounded,
            size: size * 0.30,
            color: scheme.onPrimary,
          ),
        ],
      ),
    );
  }
}
