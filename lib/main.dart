import 'package:flutter/material.dart';

void main() {
  runApp(const SecureNotesApp());
}

class SecureNotesApp extends StatelessWidget {
  const SecureNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Secure Notes',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF174C4F),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7F7),
        textTheme: const TextTheme(
          displaySmall: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w700,
            color: Color(0xFF102A2C),
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF102A2C),
          ),
          bodyMedium: TextStyle(
            fontSize: 15,
            height: 1.45,
            color: Color(0xFF3D4E50),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(theme: theme),
              const SizedBox(height: 20),
              const _SummaryStrip(),
              const SizedBox(height: 20),
              Text('Project Layout', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              const _LayoutCard(
                icon: Icons.lock_outline,
                title: 'Authentication Gate',
                description:
                    'Lock the notes list behind fingerprint or face unlock before anything sensitive is shown.',
              ),
              const SizedBox(height: 12),
              const _LayoutCard(
                icon: Icons.list_alt_outlined,
                title: 'Notes Workspace',
                description:
                    'Show the notes list with swipe delete, drag reorder, add, edit, and delete-all actions.',
              ),
              const SizedBox(height: 12),
              const _LayoutCard(
                icon: Icons.translate_outlined,
                title: 'Localized Forms',
                description:
                    'Keep every visible label and validation message ready for at least English and one extra language.',
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Task Checklist', style: theme.textTheme.titleLarge),
                  Text(
                    'Roadmap',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF6A7A7C),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const _TaskChecklist(),
              const SizedBox(height: 24),
              Text(
                'Recommended Build Order',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              const _BuildOrderCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF12393B), Color(0xFF2F6B6F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F12393B),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.shield_moon_outlined, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Text(
            'Secure Notes',
            style: theme.textTheme.displaySmall?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 10),
          Text(
            'A privacy-first notes app with biometric access, local persistence, and a clean multilingual workflow.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _HeaderChip(label: 'SQLite'),
              _HeaderChip(label: 'Biometrics'),
              _HeaderChip(label: 'Reorderable List'),
              _HeaderChip(label: 'Localization'),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderChip extends StatelessWidget {
  const _HeaderChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      labelStyle: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      backgroundColor: Colors.white.withValues(alpha: 0.14),
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    );
  }
}

class _SummaryStrip extends StatelessWidget {
  const _SummaryStrip();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: _SummaryCard(
            value: '6',
            label: 'Core features',
            icon: Icons.dashboard_outlined,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _SummaryCard(
            value: '2',
            label: 'Languages',
            icon: Icons.language_outlined,
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2E8E8)),
      ),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF3F3),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFF1D5D61)),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: const Color(0xFF102A2C),
                ),
              ),
              Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF6A7A7C),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LayoutCard extends StatelessWidget {
  const _LayoutCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2E8E8)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF3F3),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: const Color(0xFF1D5D61)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskChecklist extends StatelessWidget {
  const _TaskChecklist();

  static const _items = <_TaskItem>[
    _TaskItem(
      title: 'Set up SQLite storage',
      description:
          'Create a database service with get, add, update, delete, and delete-all methods.',
      done: true,
    ),
    _TaskItem(
      title: 'Add biometric authentication',
      description:
          'Gate the note list behind local_auth with graceful failure handling.',
      done: false,
    ),
    _TaskItem(
      title: 'Build notes list screen',
      description:
          'Show notes in a reorderable list with swipe-to-delete and a delete-all action.',
      done: false,
    ),
    _TaskItem(
      title: 'Create add and edit forms',
      description:
          'Validate title and description fields, then persist the result to the database.',
      done: false,
    ),
    _TaskItem(
      title: 'Add localization',
      description:
          'Translate every visible string and set up Flutter l10n for English and one extra language.',
      done: false,
    ),
    _TaskItem(
      title: 'Polish README and testing',
      description:
          'Document the app flow and verify persistence, biometrics, and multilingual UI on a device.',
      done: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _TaskTile(item: item),
            ),
          )
          .toList(growable: false),
    );
  }
}

class _TaskTile extends StatelessWidget {
  const _TaskTile({required this.item});

  final _TaskItem item;

  @override
  Widget build(BuildContext context) {
    final Color accentColor = item.done
        ? const Color(0xFF1D7A57)
        : const Color(0xFF6A7A7C);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8E8)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 28,
            width: 28,
            decoration: BoxDecoration(
              color: item.done
                  ? const Color(0xFFE4F2EB)
                  : const Color(0xFFF1F4F4),
              shape: BoxShape.circle,
            ),
            child: Icon(
              item.done ? Icons.check : Icons.radio_button_unchecked,
              size: 18,
              color: accentColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontSize: 17),
                ),
                const SizedBox(height: 5),
                Text(
                  item.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BuildOrderCard extends StatelessWidget {
  const _BuildOrderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF102A2C),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _OrderStep(number: '1', text: 'Database and model layer'),
          SizedBox(height: 12),
          _OrderStep(number: '2', text: 'Biometric gate and access flow'),
          SizedBox(height: 12),
          _OrderStep(number: '3', text: 'Main notes list and gestures'),
          SizedBox(height: 12),
          _OrderStep(number: '4', text: 'Add and edit screens with validation'),
          SizedBox(height: 12),
          _OrderStep(number: '5', text: 'Localization and final polish'),
        ],
      ),
    );
  }
}

class _OrderStep extends StatelessWidget {
  const _OrderStep({required this.number, required this.text});

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 28,
          width: 28,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
        ),
      ],
    );
  }
}

class _TaskItem {
  const _TaskItem({
    required this.title,
    required this.description,
    required this.done,
  });

  final String title;
  final String description;
  final bool done;
}
