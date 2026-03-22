// Settings screen: auth stubs, dark mode, data export, GDPR.

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import '../../../data/providers/providers.dart';
import '../../theme/app_theme.dart';
import '../../widgets/glass_card.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.only(bottom: 100),
            children: [
              // Header
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 4),
                child: Text(
                  'Einstellungen',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Text(
                  'App-Konfiguration & Konto',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 13,
                  ),
                ),
              ),

              // Account section
              _sectionHeader('Konto'),
              GlassCard(
                onTap: () => _showAuthDialog(context),
                child: const Row(
                  children: [
                    Icon(Icons.person_outline_rounded,
                        color: AppColors.accent, size: 22),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Anmelden',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            'E-Mail oder Google-Konto',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        color: AppColors.textMuted, size: 20),
                  ],
                ),
              ),

              // Appearance
              _sectionHeader('Darstellung'),
              GlassCard(
                child: Row(
                  children: [
                    const Icon(Icons.dark_mode_rounded,
                        color: AppColors.accent, size: 22),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Text(
                        'Dunkler Modus',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Switch(
                      value: ref.watch(isDarkModeProvider),
                      onChanged: (value) {
                        ref.read(isDarkModeProvider.notifier).toggle(value);
                      },
                      activeThumbColor: AppColors.accent,
                    ),
                  ],
                ),
              ),

              // Data
              _sectionHeader('Daten'),
              GlassCard(
                onTap: () => _exportData(context, ref),
                child: const Row(
                  children: [
                    Icon(Icons.download_rounded,
                        color: AppColors.accent, size: 22),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Daten exportieren',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            'Garage & Wartungsdaten als JSON',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        color: AppColors.textMuted, size: 20),
                  ],
                ),
              ),

              // Cloud Sync stub
              GlassCard(
                child: Row(
                  children: [
                    const Icon(Icons.cloud_outlined,
                        color: AppColors.textMuted, size: 22),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Cloud-Synchronisation',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            'Demnächst verfügbar',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'SOON',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Legal / GDPR
              _sectionHeader('Rechtliches'),
              GlassCard(
                onTap: () => _showGdprDialog(context),
                child: const Row(
                  children: [
                    Icon(Icons.privacy_tip_outlined,
                        color: AppColors.accent, size: 22),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'Datenschutz (DSGVO)',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        color: AppColors.textMuted, size: 20),
                  ],
                ),
              ),
              GlassCard(
                onTap: () => _showImpressum(context),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline_rounded,
                        color: AppColors.accent, size: 22),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'Impressum & Lizenzen',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        color: AppColors.textMuted, size: 20),
                  ],
                ),
              ),

              // App info
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 24, 20, 8),
                child: Center(
                  child: Column(
                    children: [
                      Text(
                        'DrehMax v1.0.0',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Drehmoment-Datenbank für Profis',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: AppColors.textMuted,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  void _showAuthDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Anmelden',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Melde dich an, um deine Garage zu synchronisieren und Premium-Funktionen zu nutzen.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Google-Anmeldung kommt bald!'),
                    ),
                  );
                },
                icon: const Icon(Icons.g_mobiledata_rounded, size: 24),
                label: const Text('Mit Google anmelden'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('E-Mail-Anmeldung kommt bald!'),
                    ),
                  );
                },
                icon: const Icon(Icons.email_outlined, size: 20),
                label: const Text('Mit E-Mail anmelden'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Future<void> _exportData(BuildContext context, WidgetRef ref) async {
    try {
      final repo = ref.read(garageRepositoryProvider);
      final jsonData = await repo.exportData();
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/drehmax_export.json');
      await file.writeAsString(jsonData);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Daten exportiert: ${file.path}'),
            backgroundColor: AppColors.surface,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Export fehlgeschlagen: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _showGdprDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text(
          'Datenschutz (DSGVO)',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: const SingleChildScrollView(
          child: Text(
            'DrehMax Datenschutzhinweise\n\n'
            '1. Datenerhebung\n'
            'DrehMax speichert Fahrzeugdaten und Wartungshistorie ausschließlich '
            'lokal auf Ihrem Gerät. Es werden keine personenbezogenen Daten an '
            'Server übertragen.\n\n'
            '2. Lokale Speicherung\n'
            'Alle Daten werden verschlüsselt auf dem Gerät gespeichert '
            '(Hive/SQLite). Sie haben jederzeit die Möglichkeit, Ihre Daten '
            'zu exportieren oder zu löschen.\n\n'
            '3. Ihre Rechte (Art. 15-21 DSGVO)\n'
            '- Recht auf Auskunft\n'
            '- Recht auf Berichtigung\n'
            '- Recht auf Löschung\n'
            '- Recht auf Datenübertragbarkeit\n\n'
            '4. Kontakt\n'
            'Bei Fragen zum Datenschutz wenden Sie sich an den App-Entwickler.\n\n'
            '5. Cloud-Synchronisation (geplant)\n'
            'Eine zukünftige Cloud-Sync-Funktion wird gemäß DSGVO implementiert '
            'und erfordert Ihre ausdrückliche Einwilligung.',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Schließen',
                style: TextStyle(color: AppColors.accent)),
          ),
        ],
      ),
    );
  }

  void _showImpressum(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text(
          'Impressum',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: const Text(
          'DrehMax - Drehmoment-Datenbank\n'
          'Version 1.0.0\n\n'
          'Entwickelt mit Flutter.\n\n'
          'Haftungshinweis: Alle Drehmomentwerte dienen als Referenz. '
          'Bitte überprüfen Sie die Werte immer mit den offiziellen '
          'Herstellerangaben.\n\n'
          'Die Fahrzeugdaten basieren auf öffentlich verfügbaren '
          'Herstellerinformationen und Werkstatthandbüchern.',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Schließen',
                style: TextStyle(color: AppColors.accent)),
          ),
        ],
      ),
    );
  }
}
