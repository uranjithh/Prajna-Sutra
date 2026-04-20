import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../services/app_state.dart';
import '../data/newsletters.dart';
import '../models/models.dart';
import '../widgets/newsletter_card.dart';
import 'reader_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _filter = 'all';

  final _filters = [
    {'key': 'all', 'label': 'All'},
    {'key': 'markets', 'label': 'Markets'},
    {'key': 'money', 'label': 'Money'},
    {'key': 'startup', 'label': 'Startup'},
    {'key': 'geopolitics', 'label': 'Geopolitics'},
    {'key': 'weekly', 'label': 'Weekly'},
    {'key': 'newspaper', 'label': 'Newspaper'},
  ];

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good Morning, Ranjith ☀️';
    if (h < 17) return 'Good Afternoon, Ranjith 🌤️';
    return 'Good Evening, Ranjith 🌙';
  }

  String _date() {
    final d = DateTime.now();
    const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${days[d.weekday % 7]} ${d.day} ${months[d.month - 1]} ${d.year}';
  }

  List<Newsletter> _filtered(AppState state) {
    if (_filter == 'newspaper') return [];
    if (_filter == 'all') return newsletters;
    return newsletters.where((n) => n.categories.contains(_filter)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final filtered = _filtered(state);
    final done = state.completed.length;
    final total = newsletters.where((n) => !n.isWeekly).length;

    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Container(
              color: AppTheme.bg2,
              padding: const EdgeInsets.fromLTRB(20, 52, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_greeting(), style: GoogleFonts.syne(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.text)),
                            const SizedBox(height: 2),
                            Text(_date(), style: GoogleFonts.robotoMono(fontSize: 11, color: AppTheme.text2)),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(state.points.toString(), style: GoogleFonts.robotoMono(fontSize: 22, fontWeight: FontWeight.w600, color: AppTheme.accent)),
                            Text('Prajna Score', style: GoogleFonts.dmSans(fontSize: 9, color: AppTheme.text2, letterSpacing: 1)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Progress card
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Row(
                      children: [
                        // Ring
                        SizedBox(
                          width: 56, height: 56,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircularProgressIndicator(
                                value: done / total.clamp(1, total),
                                backgroundColor: AppTheme.border2,
                                valueColor: const AlwaysStoppedAnimation(AppTheme.accent),
                                strokeWidth: 4,
                                strokeCap: StrokeCap.round,
                              ),
                              Text('$done/$total', style: GoogleFonts.robotoMono(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.text)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),

                        // Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('$done of $total read today', style: GoogleFonts.syne(fontSize: 14, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 4),
                              Text(done == total ? 'All done! Outstanding! 🎉' : '${total - done} remaining 📚', style: TextStyle(fontSize: 12, color: AppTheme.text2)),
                            ],
                          ),
                        ),

                        // Streak
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.accent2.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(color: AppTheme.accent2.withOpacity(0.25)),
                          ),
                          child: Text('🔥 ${state.streak}', style: GoogleFonts.robotoMono(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.accent2)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Level
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppTheme.accent.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: AppTheme.accent.withOpacity(0.25)),
                        ),
                        child: Text(state.level, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.accent)),
                      ),
                      Text('${state.points} pts', style: GoogleFonts.robotoMono(fontSize: 11, color: AppTheme.text2)),
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),

          // Start button
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              child: ElevatedButton.icon(
                onPressed: () {
                  final first = newsletters.firstWhere((n) => !state.isCompleted(n.id), orElse: () => newsletters.first);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => ReaderScreen(newsletter: first)));
                },
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text('Start Morning Briefing', style: GoogleFonts.syne(fontSize: 15, fontWeight: FontWeight.w700)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
              ),
            ),
          ),

          // Filter chips
          SliverToBoxAdapter(
            child: SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (ctx, i) {
                  final f = _filters[i];
                  final active = _filter == f['key'];
                  return GestureDetector(
                    onTap: () => setState(() => _filter = f['key']!),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: active ? AppTheme.accent : Colors.transparent,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: active ? AppTheme.accent : AppTheme.border2),
                      ),
                      child: Text(f['label']!, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w500, color: active ? Colors.white : AppTheme.text2)),
                    ),
                  );
                },
              ),
            ),
          ),

          // Newspaper cards (only when newspaper filter)
          if (_filter == 'newspaper' || _filter == 'all')
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                child: Column(
                  children: [
                    _PaperCard(id: 'ET', name: 'Economic Times', state: state),
                    const SizedBox(height: 10),
                    _PaperCard(id: 'TOI', name: 'Times of India', state: state),
                  ],
                ),
              ),
            ),

          // Newsletter section label
          if (_filter != 'newspaper')
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
                child: Text(
                  '📧 Newsletters',
                  style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: AppTheme.text3, letterSpacing: 1.2),
                ),
              ),
            ),

          // Newsletter cards
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: NewsletterCard(
                    newsletter: filtered[i],
                    isDone: state.isCompleted(filtered[i].id),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReaderScreen(newsletter: filtered[i]))),
                    onPlay: () {},
                  ),
                ),
                childCount: filtered.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaperCard extends StatelessWidget {
  final String id;
  final String name;
  final AppState state;

  const _PaperCard({required this.id, required this.name, required this.state});

  @override
  Widget build(BuildContext context) {
    final done = id == 'ET' ? state.etAdded : state.toiAdded;
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 60,
            decoration: BoxDecoration(
              color: AppTheme.text3,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(18), bottomLeft: Radius.circular(18)),
            ),
          ),
          const SizedBox(width: 14),
          const Text('📰', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: GoogleFonts.syne(fontSize: 14, fontWeight: FontWeight.w700)),
                Text(done ? '✅ Added today' : 'Add today PDF', style: TextStyle(fontSize: 11, color: done ? AppTheme.green : AppTheme.text2)),
              ],
            ),
          ),
          if (!done)
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: GestureDetector(
                onTap: () => context.read<AppState>().addPaper(id),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppTheme.accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTheme.accent.withOpacity(0.3)),
                  ),
                  child: Text('+ Add', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.accent)),
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Text('Done', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.green)),
            ),
        ],
      ),
    );
  }
}
