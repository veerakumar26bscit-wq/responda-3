import 'package:material_ui/material_ui.dart';

import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import 'guide_screen.dart';
import 'splash_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _editName(BuildContext context, String currentName) async {
    final controller = TextEditingController(text: currentName);
    final formKey = GlobalKey<FormState>();
    bool isSaving = false;

    final updated = await showDialog<String>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Edit Name'),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Your Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final trimmed = value?.trim() ?? '';
                if (trimmed.isEmpty) {
                  return 'Name cannot be empty';
                }
                if (trimmed.length < 2) {
                  return 'Enter at least 2 characters';
                }
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: isSaving ? null : () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: isSaving
                  ? null
                  : () {
                      if (!(formKey.currentState?.validate() ?? false)) return;
                      setDialogState(() => isSaving = true);
                      Navigator.of(dialogContext).pop(controller.text.trim());
                    },
              child: isSaving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (updated != null) {
      try {
        await ProgressService.instance.setUserName(updated);
      } catch (e) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not save name. Please try again.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final totalModules = GuideScreen.modules.length;

    return SafeArea(
      child: ListenableBuilder(
        listenable: ProgressService.instance,
        builder: (context, _) {
          final completed = ProgressService.instance.completedTopics;
          final bookmarks = ProgressService.instance.bookmarkedTopics;
          final isTamil = ProgressService.instance.isTamil;
          final progress = totalModules == 0 ? 0.0 : completed.length / totalModules;
          final lastScore = ProgressService.instance.lastQuizScore;
          final lastTotal = ProgressService.instance.lastQuizTotal;

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            children: [
              Text(
                'Profile',
                style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                'Your learning progress & quiz summary',
                style: theme.textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      const RespondaLogo(size: 56),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ProgressService.instance.userName,
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              isTamil ? 'சட்ட விழிப்புணர்வு சுயவிவரம்' : 'Offline legal awareness profile',
                              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Edit name',
                        onPressed: () => _editName(context, ProgressService.instance.userName),
                        icon: const Icon(Icons.edit_outlined, color: AppTheme.brandBlue),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Learning Progress',
                            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          Text(
                            '${completed.length} / $totalModules Topics',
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
                          color: AppTheme.brandBlue,
                          backgroundColor: colors.primaryContainer.withValues(alpha: 0.4),
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (completed.isEmpty)
                        Text(
                          'Open Guides and tap "Mark as Completed" to track your progress.',
                          style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                        )
                      else
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: completed
                              .map(
                                (topic) => Chip(
                                  avatar: const Icon(Icons.check_circle, size: 16, color: Colors.green),
                                  label: Text(topic, style: const TextStyle(fontSize: 12)),
                                ),
                              )
                              .toList(),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isTamil ? 'தோற்றம் (Appearance)' : 'Appearance',
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.light,
                              icon: Icon(Icons.light_mode_outlined),
                              label: Text('Light'),
                            ),
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.dark,
                              icon: Icon(Icons.dark_mode_outlined),
                              label: Text('Dark'),
                            ),
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.system,
                              icon: Icon(Icons.brightness_auto_outlined),
                              label: Text('Auto'),
                            ),
                          ],
                          selected: {ProgressService.instance.themeMode},
                          onSelectionChanged: (sel) =>
                              ProgressService.instance.setThemeMode(sel.first),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isTamil ? 'மொழி (Language)' : 'Language',
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<String>(
                          segments: const [
                            ButtonSegment<String>(value: 'en', label: Text('English')),
                            ButtonSegment<String>(value: 'ta', label: Text('தமிழ்')),
                          ],
                          selected: {ProgressService.instance.language},
                          onSelectionChanged: (sel) => ProgressService.instance.setLanguage(sel.first),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.bookmark_outlined, color: AppTheme.brandRed),
                  title: Text(isTamil ? 'சேமித்த வழிகாட்டிகள்' : 'Bookmarked Guides'),
                  trailing: Text(
                    '${bookmarks.length}',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.quiz_outlined, color: AppTheme.brandRed),
                  title: const Text('Latest Quiz Score'),
                  trailing: Text(
                    lastScore != null && lastTotal != null ? '$lastScore / $lastTotal' : 'Not taken',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: AppTheme.brandBlue.withValues(alpha: 0.3)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.gavel_rounded, color: AppTheme.brandBlue, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            isTamil ? 'சட்ட அறிவிப்பு & அதிகாரப்பூர்வ ஆதாரங்கள்' : 'Legal Disclaimer & Official Sources',
                            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isTamil
                            ? 'இந்த செயலி பொது சட்ட விழிப்புணர்வுக்காக மட்டுமே வழங்கப்படுகிறது. இது முறையான சட்ட ஆலோசனை அல்ல. தனிப்பட்ட சட்ட விவகாரங்களுக்கு தகுதியான வழக்கறிஞரை அணுகவும்.'
                            : 'Responda provides general legal awareness based on Indian road accident laws. It does not constitute formal legal advice. Consult a qualified advocate for case-specific guidance.',
                        style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        isTamil ? 'அதிகாரப்பூர்வ அரசு ஆதாரங்கள்:' : 'Official Indian Government Sources:',
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppTheme.brandBlue,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '• Motor Vehicles Act, 1988 & Amendment Act, 2019 (indiacode.nic.in)\n'
                        '• MoRTH Good Samaritan Rules, 2020 (morth.nic.in)\n'
                        '• Hit & Run Compensation Scheme, 2022 (morth.nic.in)\n'
                        '• Bharatiya Nyaya Sanhita (BNS), 2023 (indiacode.nic.in)',
                        style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
