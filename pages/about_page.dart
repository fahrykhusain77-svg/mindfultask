// lib/pages/about_page.dart
import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static const String appName = "To-Do List";
  static const String version = "1.0.0";
  static const String tagline = "Kelola tugas harian dengan rapi dan ringan.";
  static const String description =
      "Aplikasi ini dibuat untuk pembelajaran sekaligus membantu manajemen tugas pribadi. "
      "Tampil sederhana, fokus, dan mendukung tema gelap.";

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text("Tentang Aplikasi"), centerTitle: true),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _HeaderCard(appName: appName, version: version, tagline: tagline),
            const SizedBox(height: 16),
            _Section(
              title: "Ringkasan",
              child: Text(
                description,
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
              ),
            ),
            const SizedBox(height: 12),
            _Section(
              title: "Fitur Utama",
              child: Column(
                children: const [
                  _FeatureTile(
                    icon: Icons.add_task_rounded,
                    title: "Tambah & Kelola Tugas",
                    subtitle: "Tambah, edit, dan hapus tugas dengan mudah.",
                  ),
                  _FeatureTile(
                    icon: Icons.filter_alt_rounded,
                    title: "Filter Tugas",
                    subtitle: "Saring tugas berdasarkan status atau kebutuhan.",
                  ),
                  _FeatureTile(
                    icon: Icons.dark_mode_rounded,
                    title: "Tema Gelap",
                    subtitle: "Nyaman dipakai di malam hari.",
                  ),
                  _FeatureTile(
                    icon: Icons.person_rounded,
                    title: "User Profile",
                    subtitle: "Kelola profil pengguna sederhana.",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _Section(
              title: "Info Aplikasi",
              child: Column(
                children: const [
                  _InfoRow(label: "Nama", value: appName),
                  _InfoRow(label: "Versi", value: version),
                  _InfoRow(label: "Platform", value: "Flutter"),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Fitur ini bisa kamu sambungkan ke halaman Privacy Policy.",
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.privacy_tip_rounded),
                    label: const Text("Kebijakan"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Fitur ini bisa kamu sambungkan ke email/WhatsApp.",
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.support_agent_rounded),
                    label: const Text("Bantuan"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                "© ${DateTime.now().year} $appName",
                style: theme.textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  final String appName;
  final String version;
  final String tagline;

  const _HeaderCard({
    required this.appName,
    required this.version,
    required this.tagline,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [cs.primaryContainer, cs.secondaryContainer],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 20), // ~0.08
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: cs.surface.withValues(alpha: 153), // 0.6
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.checklist_rounded, color: cs.primary, size: 30),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appName,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Versi $version",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  tagline,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: cs.outlineVariant.withValues(alpha: 153), // 0.6
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: ListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: cs.primaryContainer.withValues(alpha: 204), // 0.8
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: cs.primary),
        ),
        title: Text(
          title,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: cs.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
