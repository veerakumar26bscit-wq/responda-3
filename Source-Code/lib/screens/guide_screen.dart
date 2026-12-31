import 'package:material_ui/material_ui.dart';

import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import 'emergency_contacts_screen.dart';
import 'witness_guide_screen.dart';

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

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  static const List<LegalModule> modules = [
    LegalModule(
      title: 'Good Samaritan Protection',
      summary: 'Citizens who help accident victims in good faith are legally protected from civil and criminal liability.',
      keyPoints: [
        'You are not forced to give your name, address, or personal details to police or hospitals.',
        'Hospitals must provide immediate stabilization care without demanding upfront payment.',
        'You will not be unnecessarily detained or called repeatedly for investigation.',
      ],
      officialReference: 'Motor Vehicles (Amendment) Act, 2019 — Section 134A & MoRTH Good Samaritan Rules (2020)',
      icon: Icons.volunteer_activism_outlined,
      accent: AppTheme.brandRed,
    ),
    LegalModule(
      title: 'Duty to Stop & Report',
      summary: 'Drivers involved in an accident causing injury or damage must stop, arrange medical help, and inform the police.',
      keyPoints: [
        'Ensure medical attention is provided to the injured person at the nearest hospital.',
        'Report the incident to the nearest police station within 24 hours.',
        'Cooperate with officials by sharing your driving license, registration, and insurance details.',
      ],
      officialReference: 'Motor Vehicles Act, 1988 — Section 134',
      icon: Icons.local_police_outlined,
      accent: AppTheme.brandBlue,
    ),
    LegalModule(
      title: 'Third-Party Insurance & Claims',
      summary: 'Every motor vehicle in India must carry valid third-party insurance to cover injury or property damage to others.',
      keyPoints: [
        'Inform the insurer promptly and keep copies of the FIR/report and medical bills.',
        'Victims or families may file compensation claims before the Motor Accidents Claims Tribunal (MACT).',
        'No-fault / interim relief provisions help cover urgent medical expenses.',
      ],
      officialReference: 'Motor Vehicles Act, 1988 — Sections 146, 165 & 166',
      icon: Icons.shield_outlined,
      accent: AppTheme.brandBlue,
    ),
    LegalModule(
      title: 'Hit-and-Run Compensation',
      summary: 'When the offending vehicle cannot be identified, victims can seek fixed government compensation.',
      keyPoints: [
        'Submit an application with the police report and hospital records to the Claims Enquiry Officer.',
        'Covers both grievous hurt and fatal hit-and-run road accidents.',
        'Processed under the Central Government Motor Vehicle Accident Fund scheme.',
      ],
      officialReference: 'Motor Vehicles Act, 1988 — Section 161 & Compensation of Victims of Hit and Run Motor Accidents Scheme, 2022',
      icon: Icons.gavel_rounded,
      accent: AppTheme.brandRed,
    ),
    LegalModule(
      title: 'Rash or Negligent Driving',
      summary: 'Reckless driving that endangers human life or causes injury/death carries criminal penalties.',
      keyPoints: [
        'Avoid speeding, distracted driving, or driving under the influence of alcohol/drugs.',
        'Leaving an injured victim without reporting can significantly increase legal penalties.',
        'Objective scene documentation helps establish accurate facts.',
      ],
      officialReference: 'Bharatiya Nyaya Sanhita (BNS), 2023 — Sections 281, 125 & 106',
      icon: Icons.warning_amber_rounded,
      accent: AppTheme.brandRed,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Legal Guides',
            style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Indian accident-related laws & official references',
            style: theme.textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),
          Card(
            clipBehavior: Clip.antiAlias,
            color: AppTheme.brandBlue,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              leading: const Icon(Icons.directions_run_rounded, color: Colors.white),
              title: const Text(
                'Witness Step-by-Step Guide',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
              ),
              subtitle: const Text(
                'Interactive checklist for bystanders at an accident scene',
                style: TextStyle(color: Colors.white70),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const WitnessGuideScreen()),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            color: AppTheme.brandRed,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              leading: const Icon(Icons.phone_in_talk_rounded, color: Colors.white),
              title: const Text(
                'Emergency Contacts (Call)',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
              ),
              subtitle: const Text(
                'Quick click-to-call numbers: 112, 108, 100, 1073 & more',
                style: TextStyle(color: Colors.white70),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const EmergencyContactsScreen()),
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...modules.map(
            (module) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.5)),
                ),
                child: ExpansionTile(
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: module.accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(module.icon, color: module.accent),
                  ),
                  title: Text(
                    module.title,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    module.summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(),
                    const SizedBox(height: 6),
                    Text(
                      'Key Points',
                      style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    ...module.keyPoints.map(
                      (point) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.check_circle_outline, size: 16, color: module.accent),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(point, style: theme.textTheme.bodyMedium),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.brandBlue.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'OFFICIAL REFERENCE',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.brandBlue,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            module.officialReference,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colors.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    ListenableBuilder(
                      listenable: ProgressService.instance,
                      builder: (context, _) {
                        final isDone = ProgressService.instance.completedTopics.contains(module.title);
                        return Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton.tonalIcon(
                            onPressed: () => ProgressService.instance.toggleTopic(module.title),
                            icon: Icon(isDone ? Icons.check_circle : Icons.radio_button_unchecked),
                            label: Text(isDone ? 'Completed' : 'Mark as Completed'),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Disclaimer: Provided for general legal awareness in India and does not constitute formal legal advice.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
