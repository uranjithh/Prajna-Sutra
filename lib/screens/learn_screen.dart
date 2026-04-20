import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../services/app_state.dart';
import '../data/newsletters.dart';
import '../models/models.dart';
import 'reader_screen.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});
  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> with SingleTickerProviderStateMixin {
  late TabController _tabs;
  int _fcIdx = 0;
  bool _flipped = false;
  int _fcRight = 0;
  int _fcWrong = 0;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: AppTheme.bg2,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Learn 🧠', style: GoogleFonts.syne(fontSize: 24, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 14),
                  TabBar(
                    controller: _tabs,
                    isScrollable: true,
                    tabs: const [Tab(text: 'Flashcards'), Tab(text: 'Glossary'), Tab(text: 'Saved'), Tab(text: 'Analytics'), Tab(text: 'Add Content')],
                    labelStyle: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w600),
                    unselectedLabelColor: AppTheme.text2,
                    labelColor: AppTheme.accent,
                    indicatorColor: AppTheme.accent,
                    dividerColor: AppTheme.border,
                    tabAlignment: TabAlignment.start,
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabs,
                children: [
                  _FlashTab(fcIdx: _fcIdx, flipped: _flipped, fcRight: _fcRight, fcWrong: _fcWrong,
                    onFlip: () => setState(() => _flipped = !_flipped),
                    onAnswer: (correct) {
                      setState(() {
                        if (correct) _fcRight++; else _fcWrong++;
                        _fcIdx = (_fcIdx + 1) % flashcards.length;
                        _flipped = false;
                      });
                    }),
                  const _GlossaryTab(),
                  const _SavedTab(),
                  const _AnalyticsTab(),
                  const _AddContentTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── FLASHCARDS TAB ──
class _FlashTab extends StatelessWidget {
  final int fcIdx;
  final bool flipped;
  final int fcRight;
  final int fcWrong;
  final VoidCallback onFlip;
  final Function(bool) onAnswer;
  const _FlashTab({required this.fcIdx, required this.flipped, required this.fcRight, required this.fcWrong, required this.onFlip, required this.onAnswer});

  @override
  Widget build(BuildContext context) {
    final card = flashcards[fcIdx % flashcards.length];
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text('Tap card to reveal answer', style: TextStyle(fontSize: 12, color: AppTheme.text2)),
          const SizedBox(height: 14),

          // Card
          GestureDetector(
            onTap: onFlip,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 200, width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: flipped
                    ? [AppTheme.accent.withOpacity(0.15), const Color(0xFFA78BFA).withOpacity(0.1)]
                    : [AppTheme.card, AppTheme.card2],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: flipped ? AppTheme.accent.withOpacity(0.3) : AppTheme.border2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(flipped ? 'Definition' : 'Term', style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: AppTheme.text3, letterSpacing: 1.2)),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      flipped ? card['def'] as String : card['term'] as String,
                      style: flipped
                        ? TextStyle(fontSize: 14, color: AppTheme.text2, height: 1.7)
                        : GoogleFonts.syne(fontSize: 22, fontWeight: FontWeight.w800),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  if (!flipped) ...[
                    const SizedBox(height: 12),
                    Text('Tap to reveal', style: TextStyle(fontSize: 11, color: AppTheme.text3)),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Buttons
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => onAnswer(false),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: AppTheme.red.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.red.withOpacity(0.3)),
                    ),
                    alignment: Alignment.center,
                    child: Text('Did not know', style: GoogleFonts.syne(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.red)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () => onAnswer(true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: AppTheme.green.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.green.withOpacity(0.3)),
                    ),
                    alignment: Alignment.center,
                    child: Text('Got it!', style: GoogleFonts.syne(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.green)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Stats
          Row(
            children: [
              Expanded(child: _FStat(value: fcRight.toString(), label: 'Correct', color: AppTheme.green)),
              const SizedBox(width: 10),
              Expanded(child: _FStat(value: fcWrong.toString(), label: 'Review', color: AppTheme.red)),
              const SizedBox(width: 10),
              Expanded(child: _FStat(value: '${(flashcards.length - fcRight - fcWrong).clamp(0, flashcards.length)}', label: 'Remaining', color: AppTheme.text)),
            ],
          ),
        ],
      ),
    );
  }
}

class _FStat extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _FStat({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
      child: Column(children: [
        Text(value, style: GoogleFonts.robotoMono(fontSize: 20, fontWeight: FontWeight.w600, color: color)),
        Text(label, style: TextStyle(fontSize: 11, color: AppTheme.text2)),
      ]),
    );
  }
}

// ── GLOSSARY TAB ──
class _GlossaryTab extends StatelessWidget {
  const _GlossaryTab();

  static const _defaults = [
    {'term': 'Petroyuan', 'def': 'Pricing oil in Chinese yuan to reduce US dollar dominance in global energy trade.', 'color': 0xFFF59E0B},
    {'term': 'Strait of Hormuz', 'def': 'Critical waterway between Persian Gulf and Arabian Sea. 90% of India LPG passes through it.', 'color': 0xFFEF4444},
    {'term': 'E-commerce Moratorium', 'def': '1998 WTO agreement to not impose customs on electronic transmissions. Expired in 2026.', 'color': 0xFF8B5CF6},
    {'term': 'Private Credit', 'def': 'Loans provided by non-bank investment funds. Currently a \$1.8 trillion global market.', 'color': 0xFF10B981},
    {'term': 'CGD', 'def': 'City Gas Distribution — framework for piped cooking gas supply to homes across India.', 'color': 0xFF3B82F6},
    {'term': 'D2C Brand', 'def': 'Direct-to-Consumer — sells directly to customers, bypassing traditional retail entirely.', 'color': 0xFFEC4899},
    {'term': 'UPI', 'def': 'Unified Payments Interface — India real-time digital payment system with nationwide reach.', 'color': 0xFF06B6D4},
    {'term': 'CAGR', 'def': 'Compound Annual Growth Rate — yearly growth rate of an investment over a specified period.', 'color': 0xFF84CC16},
    {'term': 'AIF', 'def': 'Alternative Investment Fund — privately pooled investment vehicle regulated by SEBI in India.', 'color': 0xFFF97316},
    {'term': 'Spaced Repetition', 'def': 'Learning method where content is reviewed at increasing intervals for maximum retention.', 'color': 0xFFA855F7},
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final all = [...state.glossary.map((g) => {'term': g.term, 'def': g.definition, 'color': 0xFF7C6EF5}), ..._defaults];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: all.map((w) => Container(
        margin: const EdgeInsets.only(bottom: 1),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.border))),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(width: 4, height: 40, decoration: BoxDecoration(color: Color(w['color'] as int), borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(w['term'] as String, style: GoogleFonts.syne(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.text)),
                  const SizedBox(height: 4),
                  Text(w['def'] as String, style: TextStyle(fontSize: 13, color: AppTheme.text2, height: 1.6)),
                ],
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }
}

// ── SAVED TAB ──
class _SavedTab extends StatelessWidget {
  const _SavedTab();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final saved = newsletters.where((n) => state.isSaved(n.id)).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Saved Articles', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.text2, letterSpacing: 1.2)),
        const SizedBox(height: 10),
        if (saved.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
            child: Text('No saved articles yet.\nTap bookmark while reading.', style: TextStyle(fontSize: 13, color: AppTheme.text3, height: 1.5), textAlign: TextAlign.center),
          )
        else
          ...saved.map((n) {
            Color c;
            try { c = Color(int.parse(n.color.replaceFirst('#', '0xFF'))); } catch (_) { c = AppTheme.accent; }
            return GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReaderScreen(newsletter: n))),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
                child: Row(children: [
                  Container(width: 8, height: 8, decoration: BoxDecoration(color: c, shape: BoxShape.circle)),
                  const SizedBox(width: 10),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(n.name, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600)),
                    Text(n.headline, style: TextStyle(fontSize: 12, color: AppTheme.text2), maxLines: 1, overflow: TextOverflow.ellipsis),
                  ])),
                  const Text('❤️'),
                ]),
              ),
            );
          }),

        const SizedBox(height: 20),
        Text('Research Desk 💡', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.text2, letterSpacing: 1.2)),
        const SizedBox(height: 10),
        if (state.insights.isEmpty)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
            child: Text('Tap ✏️ while reading to save insights here.', style: TextStyle(fontSize: 13, color: AppTheme.text3)),
          )
        else
          ...state.insights.map((ins) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.green.withOpacity(0.2))),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('"${ins.text}"', style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic, color: AppTheme.text2, height: 1.6)),
              const SizedBox(height: 4),
              Text('${ins.source} · ${ins.savedAt.day}/${ins.savedAt.month}', style: TextStyle(fontSize: 11, color: AppTheme.text3)),
            ]),
          )),
      ],
    );
  }
}

// ── ANALYTICS TAB ──
class _AnalyticsTab extends StatelessWidget {
  const _AnalyticsTab();

  static const _badges = [
    {'icon': '🔥', 'label': 'On Fire', 'desc': '7 day streak'},
    {'icon': '📈', 'label': 'Market Guru', 'desc': 'Read Bloomberg'},
    {'icon': '🚀', 'label': 'Startup Nerd', 'desc': 'Read Inc42'},
    {'icon': '🌏', 'label': 'Diplomat', 'desc': 'ORF+Diplomat'},
    {'icon': '⚡', 'label': 'Speed Reader', 'desc': 'Read 3 today'},
    {'icon': '🏆', 'label': 'Mastermind', 'desc': '1000 pts'},
    {'icon': '📚', 'label': 'Deep Diver', 'desc': 'Deep Read done'},
    {'icon': '💯', 'label': 'Perfect', 'desc': 'Score 5/5'},
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final wk = ((state.completed.length / 7) * 100).clamp(0.0, 100.0);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Prajna Score
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [AppTheme.accent.withOpacity(0.2), const Color(0xFFA78BFA).withOpacity(0.1)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.accent.withOpacity(0.3)),
          ),
          child: Column(children: [
            Text(state.points.toString(), style: GoogleFonts.robotoMono(fontSize: 52, fontWeight: FontWeight.w600, color: AppTheme.accent)),
            Text('Your Prajna Score', style: GoogleFonts.dmSans(fontSize: 11, color: AppTheme.text2, letterSpacing: 1.2)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(color: AppTheme.accent.withOpacity(0.15), borderRadius: BorderRadius.circular(100), border: Border.all(color: AppTheme.accent.withOpacity(0.3))),
              child: Text(state.level, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.accent)),
            ),
          ]),
        ),
        const SizedBox(height: 12),

        // Stats grid
        Row(children: [
          _AStat(value: state.completed.length.toString(), label: 'Articles Read'),
          const SizedBox(width: 10),
          _AStat(value: '🔥 ${state.streak}', label: 'Day Streak', color: AppTheme.accent2),
        ]),
        const SizedBox(height: 10),
        Row(children: [
          _AStat(value: '${state.accuracy}%', label: 'Quiz Accuracy', color: AppTheme.green),
          const SizedBox(width: 10),
          _AStat(value: '${state.glossary.length + 10}', label: 'Words Learned', color: AppTheme.accent),
        ]),
        const SizedBox(height: 16),

        // Consistency bars
        Text('Consistency', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.text2, letterSpacing: 1.2)),
        const SizedBox(height: 10),
        _CBar(label: 'This Week', value: wk / 100),
        _CBar(label: 'Quiz Accuracy', value: state.accuracy / 100),
        const SizedBox(height: 16),

        // Badges
        Text('Badges', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.text2, letterSpacing: 1.2)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8, runSpacing: 8,
          children: _badges.map((b) {
            final earned = _isEarned(b['label'] as String, context.read<AppState>());
            return Container(
              width: 80,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: earned ? AppTheme.accent.withOpacity(0.08) : AppTheme.card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: earned ? AppTheme.accent.withOpacity(0.3) : AppTheme.border),
              ),
              child: Column(children: [
                Opacity(opacity: earned ? 1.0 : 0.25, child: Text(b['icon'] as String, style: const TextStyle(fontSize: 24))),
                const SizedBox(height: 4),
                Text(b['label'] as String, style: GoogleFonts.dmSans(fontSize: 9, fontWeight: FontWeight.w600, color: AppTheme.text2), textAlign: TextAlign.center),
                if (earned) Text('EARNED', style: GoogleFonts.dmSans(fontSize: 8, fontWeight: FontWeight.w700, color: AppTheme.green)),
              ]),
            );
          }).toList(),
        ),
      ],
    );
  }

  bool _isEarned(String label, AppState s) {
    switch (label) {
      case 'On Fire': return s.streak >= 7;
      case 'Market Guru': return s.completed.any((id) => [1,2,7].contains(id));
      case 'Startup Nerd': return s.completed.any((id) => [4,8,9,10,11].contains(id));
      case 'Diplomat': return s.completed.contains(5) || s.completed.contains(6);
      case 'Speed Reader': return s.completed.length >= 3;
      case 'Mastermind': return s.points >= 1000;
      case 'Deep Diver': return s.completed.any((id) => newsletters.firstWhere((n) => n.id == id, orElse: () => newsletters.first).difficulty == 'deep');
      case 'Perfect': return s.quizScore == 5;
      default: return false;
    }
  }
}

class _AStat extends StatelessWidget {
  final String value;
  final String label;
  final Color? color;
  const _AStat({required this.value, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.border)),
        child: Column(children: [
          Text(value, style: GoogleFonts.syne(fontSize: 20, fontWeight: FontWeight.w800, color: color ?? AppTheme.text)),
          const SizedBox(height: 3),
          Text(label, style: TextStyle(fontSize: 11, color: AppTheme.text2)),
        ]),
      ),
    );
  }
}

class _CBar extends StatelessWidget {
  final String label;
  final double value;
  const _CBar({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final pct = (value * 100).round();
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w500)),
          Text('$pct%', style: GoogleFonts.robotoMono(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.accent)),
        ]),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: LinearProgressIndicator(value: value, backgroundColor: AppTheme.border, valueColor: const AlwaysStoppedAnimation(AppTheme.accent), minHeight: 6),
        ),
      ]),
    );
  }
}

// ── ADD CONTENT TAB ──
class _AddContentTab extends StatelessWidget {
  const _AddContentTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Select photos from your gallery to add magazine or newspaper content.',
          style: TextStyle(fontSize: 13, color: AppTheme.text2, height: 1.5)),
        const SizedBox(height: 16),

        // Source chips
        Text('Source', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.text2, letterSpacing: 1.2)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8, runSpacing: 8,
          children: ['The Week', 'Outlook Money', 'Outlook Business', 'The Hindu', 'Vijaya Karnataka', 'Other'].map((s) =>
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(100), border: Border.all(color: AppTheme.border2)),
              child: Text(s, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w500, color: AppTheme.text2)),
            )
          ).toList(),
        ),
        const SizedBox(height: 20),

        // Gallery button
        ElevatedButton.icon(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gallery picker — uses image_picker package'), backgroundColor: AppTheme.card2)),
          icon: const Icon(Icons.photo_library_rounded),
          label: Text('Open Gallery', style: GoogleFonts.syne(fontWeight: FontWeight.w700)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.card,
            foregroundColor: AppTheme.text,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: const BorderSide(color: AppTheme.border2)),
            elevation: 0,
          ),
        ),
        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppTheme.accent2.withOpacity(0.06), borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.accent2.withOpacity(0.2))),
          child: Text('Take photo anytime → Open app → Learn → Add Content → Select → Save ✅',
            style: TextStyle(fontSize: 12, color: AppTheme.text2, height: 1.6)),
        ),
      ],
    );
  }
}