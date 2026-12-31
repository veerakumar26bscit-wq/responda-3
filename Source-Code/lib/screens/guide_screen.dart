import 'package:material_ui/material_ui.dart';

import '../models/legal_module.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import 'emergency_contacts_screen.dart';
import 'witness_guide_screen.dart';

class GuideScreen extends StatefulWidget {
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
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  bool _savedOnly = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListenableBuilder(
        listenable: ProgressService.instance,
        builder: (context, _) {
          final isTamil = ProgressService.instance.isTamil;
          final bookmarks = ProgressService.instance.bookmarkedTopics;
          final completed = ProgressService.instance.completedTopics;
          final visibleModules = _savedOnly
              ? GuideScreen.modules.where((m) => bookmarks.contains(m.title)).toList()
              : GuideScreen.modules;

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            children: [
              Text(
                isTamil ? 'சட்ட வழிகாட்டிகள்' : 'Legal Guides',
                style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                isTamil
                    ? 'இந்திய விபத்து தொடர்பான சட்டங்கள் & அதிகாரப்பூர்வ குறிப்புகள்'
                    : 'Indian accident-related laws & official references',
                style: theme.textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Chip(
                  avatar: const Icon(Icons.offline_pin, size: 18, color: Colors.green),
                  label: Text(
                    isTamil ? 'இணையம் இன்றி செயல்படும் (Offline)' : 'Available Offline — No internet needed',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                clipBehavior: Clip.antiAlias,
                color: AppTheme.brandBlue,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  leading: const Icon(Icons.directions_run_rounded, color: Colors.white),
                  title: Text(
                    isTamil ? 'சாட்சி வழிகாட்டி' : 'Witness Step-by-Step Guide',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(
                    isTamil
                        ? 'விபத்து நடந்த இடத்தில் செய்ய வேண்டிய படிகள்'
                        : 'Interactive checklist for bystanders at an accident scene',
                    style: const TextStyle(color: Colors.white70),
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
                  title: Text(
                    isTamil ? 'அவசர தொடர்புகள் (அழைக்க)' : 'Emergency Contacts (Call)',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                  ),
                  subtitle: const Text(
                    '112, 108, 100, 1073, 101, 1091',
                    style: TextStyle(color: Colors.white70),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const EmergencyContactsScreen()),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  FilterChip(
                    selected: !_savedOnly,
                    label: Text(isTamil ? 'அனைத்தும்' : 'All (${GuideScreen.modules.length})'),
                    onSelected: (_) => setState(() => _savedOnly = false),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    selected: _savedOnly,
                    avatar: const Icon(Icons.bookmark, size: 16),
                    label: Text(isTamil ? 'சேமித்தவை (${bookmarks.length})' : 'Bookmarked (${bookmarks.length})'),
                    onSelected: (_) => setState(() => _savedOnly = true),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (visibleModules.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      isTamil
                          ? 'இன்னும் எந்த வழிகாட்டியும் சேமிக்கப்படவில்லை.'
                          : 'No bookmarked guides yet. Tap the bookmark icon on any legal guide to save it here.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ),
                )
              else
                ...visibleModules.map(
                  (module) {
                    final isBookmarked = bookmarks.contains(module.title);
                    final isDone = completed.contains(module.title);
                    return Padding(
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
                              isTamil ? 'முக்கிய குறிப்புகள்' : 'Key Points',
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
                                  Text(
                                    isTamil ? 'அதிகாரப்பூர்வ குறிப்பு' : 'OFFICIAL REFERENCE',
                                    style: const TextStyle(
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
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark guide',
                                  onPressed: () => ProgressService.instance.toggleBookmark(module.title),
                                  icon: Icon(
                                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                                    color: isBookmarked ? AppTheme.brandRed : colors.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                FilledButton.tonalIcon(
                                  onPressed: () => ProgressService.instance.toggleTopic(module.title),
                                  icon: Icon(isDone ? Icons.check_circle : Icons.radio_button_unchecked),
                                  label: Text(
                                    isDone
                                        ? (isTamil ? 'முடிந்தது' : 'Completed')
                                        : (isTamil ? 'முடித்ததாக குறிக்க' : 'Mark as Completed'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              const SizedBox(height: 4),
              Text(
                isTamil
                    ? 'குறிப்பு: இது பொது சட்ட விழிப்புணர்வுக்காக மட்டுமே; முறையான சட்ட ஆலோசனை அல்ல.'
                    : 'Disclaimer: Provided for general legal awareness in India and does not constitute formal legal advice.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          );
        },
      ),
    );
  }
}
