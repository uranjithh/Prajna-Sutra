import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../services/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('Settings', style: GoogleFonts.syne(fontSize: 24, fontWeight: FontWeight.w800)),
            const SizedBox(height: 20),

            // Gmail
            ElevatedButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gmail OAuth — Phase 2!'), backgroundColor: AppTheme.card2)),
              icon: const Icon(Icons.email_rounded),
              label: Text('Connect Gmail Account', style: GoogleFonts.syne(fontSize: 14, fontWeight: FontWeight.w700)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4285F4),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
            ),
            const SizedBox(height: 24),

            // Audio
            _Section(title: 'Audio', children: [
              _ToggleItem(title: 'Bloomberg Morning Auto Audio', subtitle: 'Plays automatically on open', value: true),
              _ToggleItem(title: 'Bloomberg Evening Auto Audio', subtitle: 'Plays automatically on open', value: true),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('TTS Speed', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w500)),
                subtitle: Text('${state.ttsSpeed.toStringAsFixed(1)}x', style: TextStyle(fontSize: 11, color: AppTheme.text2)),
                trailing: SizedBox(
                  width: 150,
                  child: Slider(
                    value: state.ttsSpeed,
                    min: 0.5, max: 2.0, divisions: 6,
                    activeColor: AppTheme.accent,
                    onChanged: (v) { state.ttsSpeed = v; state.notifyListeners(); },
                  ),
                ),
              ),
            ]),

            // Notifications
            _Section(title: 'Notifications', children: [
              _NotifItem(icon: '🧠', title: 'Morning Flashcards', subtitle: 'Daily 5:00 AM'),
              _NotifItem(icon: '📬', title: 'Unread Reminders', subtitle: '6AM · 9AM · 12PM · 6PM'),
              _NotifItem(icon: '🌙', title: 'Night Flashcards', subtitle: 'Daily 9:00 PM'),
              _NotifItem(icon: '💰', title: 'ET Wealth Reminder', subtitle: 'Every Saturday 8:00 AM'),
              _ToggleItem(title: 'Silent After 9 PM', subtitle: 'No notifications after 9:00 PM', value: true),
            ]),

            // Sources
            _Section(title: 'Newsletter Sources', children: [
              ...['Bloomberg Morning', 'Bloomberg Evening', 'Finshots', 'Inc42 Daily', 'ORF Weekly', 'The Diplomat'].map((name) =>
                _ToggleItem(title: name, subtitle: '', value: true),
              ),
            ]),

            const SizedBox(height: 20),
            Text('Prajna Sutra v1.0 · Your Knowledge Weapon 🧠\nPhase 2: Gmail API · AI Word Helper · OCR coming soon',
              style: GoogleFonts.robotoMono(fontSize: 10, color: AppTheme.text3, height: 1.6),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _Section({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.text2, letterSpacing: 1.2)),
        const SizedBox(height: 10),
        ...children,
        const SizedBox(height: 20),
      ],
    );
  }
}

class _ToggleItem extends StatefulWidget {
  final String title;
  final String subtitle;
  final bool value;
  const _ToggleItem({required this.title, required this.subtitle, required this.value});

  @override
  State<_ToggleItem> createState() => _ToggleItemState();
}

class _ToggleItemState extends State<_ToggleItem> {
  late bool _val;

  @override
  void initState() {
    super.initState();
    _val = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
      child: Row(
        children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(widget.title, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w500)),
            if (widget.subtitle.isNotEmpty) Text(widget.subtitle, style: TextStyle(fontSize: 11, color: AppTheme.text2)),
          ])),
          Switch(value: _val, onChanged: (v) => setState(() => _val = v), activeColor: AppTheme.accent),
        ],
      ),
    );
  }
}

class _NotifItem extends StatefulWidget {
  final String icon;
  final String title;
  final String subtitle;
  const _NotifItem({required this.icon, required this.title, required this.subtitle});

  @override
  State<_NotifItem> createState() => _NotifItemState();
}

class _NotifItemState extends State<_NotifItem> {
  bool _val = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: AppTheme.accent2.withOpacity(0.06), borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.accent2.withOpacity(0.2))),
      child: Row(children: [
        Text(widget.icon, style: const TextStyle(fontSize: 18)),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.title, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w500)),
          Text(widget.subtitle, style: TextStyle(fontSize: 11, color: AppTheme.accent2)),
        ])),
        Switch(value: _val, onChanged: (v) => setState(() => _val = v), activeColor: AppTheme.accent),
      ]),
    );
  }
}