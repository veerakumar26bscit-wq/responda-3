import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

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

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

  static const MethodChannel _dialerChannel =
      MethodChannel('com.responda.legalawarness/dialer');

  static const List<EmergencyContact> contacts = [
    EmergencyContact(
      name: 'National Emergency',
      number: '112',
      description: 'All-in-one police, ambulance & fire helpline (India)',
      icon: Icons.emergency_rounded,
      accent: AppTheme.brandRed,
    ),
    EmergencyContact(
      name: 'Ambulance',
      number: '108',
      description: 'Emergency medical response & trauma transport',
      icon: Icons.local_hospital_outlined,
      accent: AppTheme.brandRed,
    ),
    EmergencyContact(
      name: 'Police',
      number: '100',
      description: 'Report road accidents & request immediate assistance',
      icon: Icons.local_police_outlined,
      accent: AppTheme.brandBlue,
    ),
    EmergencyContact(
      name: 'Road Accident Helpline',
      number: '1073',
      description: 'NHAI emergency helpline for highway accidents',
      icon: Icons.car_crash_outlined,
      accent: AppTheme.brandBlue,
    ),
    EmergencyContact(
      name: 'Fire & Rescue',
      number: '101',
      description: 'Vehicle fires, fuel leaks & rescue operations',
      icon: Icons.local_fire_department_outlined,
      accent: AppTheme.brandRed,
    ),
    EmergencyContact(
      name: 'Women Helpline',
      number: '1091',
      description: '24x7 safety & emergency assistance for women',
      icon: Icons.support_agent_outlined,
      accent: AppTheme.brandBlue,
    ),
  ];

  Future<void> _dial(BuildContext context, String number) async {
    try {
      await _dialerChannel.invokeMethod<void>('dial', {'number': number});
    } on PlatformException {
      if (!context.mounted) return;
      _showFallback(context, number);
    } on MissingPluginException {
      if (!context.mounted) return;
      _showFallback(context, number);
    }
  }

  void _showFallback(BuildContext context, String number) {
    Clipboard.setData(ClipboardData(text: number));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Dialer unavailable on this device. Copied $number to clipboard.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Contacts')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.brandRed.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppTheme.brandRed.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.phone_in_talk_rounded, color: AppTheme.brandRed),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Available offline. Tap any card to open your phone dialer immediately.',
                    style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...contacts.map(
            (contact) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.5)),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: contact.accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(contact.icon, color: contact.accent),
                  ),
                  title: Text(
                    contact.name,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    contact.description,
                    style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  trailing: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: contact.accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    onPressed: () => _dial(context, contact.number),
                    icon: const Icon(Icons.call, size: 16),
                    label: Text(
                      contact.number,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  onTap: () => _dial(context, contact.number),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
