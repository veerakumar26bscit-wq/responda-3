import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class WitnessStep {
  const WitnessStep({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}

class WitnessGuideScreen extends StatefulWidget {
  const WitnessGuideScreen({super.key});

  @override
  State<WitnessGuideScreen> createState() => _WitnessGuideScreenState();
}

class _WitnessGuideScreenState extends State<WitnessGuideScreen> {
  static const List<WitnessStep> _steps = [
    WitnessStep(
      title: '1. Ensure Your Safety First',
      description: 'Park away from traffic, turn on hazard lights, and watch for oncoming vehicles before approaching the scene.',
      icon: Icons.health_and_safety_outlined,
    ),
    WitnessStep(
      title: '2. Call Emergency Services',
      description: 'Dial 112 (or 108 for ambulance) immediately. Share the exact location, number of injured people, and road condition.',
      icon: Icons.call_outlined,
    ),
    WitnessStep(
      title: '3. Assist Without Causing Harm',
      description: 'Do not move severely injured victims unless there is immediate danger (like fire). Offer calm reassurance until help arrives.',
      icon: Icons.medical_services_outlined,
    ),
    WitnessStep(
      title: '4. Alert Oncoming Traffic',
      description: 'Use warning triangles or safe hand signals from the shoulder to prevent secondary collisions.',
      icon: Icons.warning_amber_rounded,
    ),
    WitnessStep(
      title: '5. Record Helpful Details',
      description: 'If safe, note the time, exact spot, vehicle registration numbers, and take clear photos for official records.',
      icon: Icons.camera_alt_outlined,
    ),
    WitnessStep(
      title: '6. Share Facts & Know Your Rights',
      description: 'Give an objective account to responders. As a Good Samaritan (Section 134A), you are protected from liability and not forced to share personal details.',
      icon: Icons.verified_user_outlined,
    ),
  ];

  final Set<int> _completed = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final progress = _completed.length / _steps.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Witness Response Guide'),
        actions: [
          if (_completed.isNotEmpty)
            TextButton(
              onPressed: () => setState(_completed.clear),
              child: const Text('Reset'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Steps Completed',
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '${_completed.length} / ${_steps.length}',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppTheme.brandBlue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      color: AppTheme.brandRed,
                      backgroundColor: colors.primaryContainer.withValues(alpha: 0.4),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...List.generate(_steps.length, (index) {
            final step = _steps[index];
            final done = _completed.contains(index);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: done ? AppTheme.brandBlue : colors.outlineVariant.withValues(alpha: 0.5),
                    width: done ? 1.5 : 1,
                  ),
                ),
                child: CheckboxListTile(
                  value: done,
                  activeColor: AppTheme.brandBlue,
                  onChanged: (checked) => setState(() {
                    if (checked ?? false) {
                      _completed.add(index);
                    } else {
                      _completed.remove(index);
                    }
                  }),
                  secondary: Icon(
                    step.icon,
                    color: done ? AppTheme.brandBlue : AppTheme.brandRed,
                  ),
                  title: Text(
                    step.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      decoration: done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(step.description, style: theme.textTheme.bodySmall),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
