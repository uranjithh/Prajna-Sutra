// ══════════════════════════════════════
// LIBRARY SCREEN
// ══════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../services/app_state.dart';
import '../data/newsletters.dart';
import '../models/models.dart';
import 'reader_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});
  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabs;
  String? _selectedSrc;
  String _search = '';

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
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
            // Header
            Container(
              color: AppTheme.bg2,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Library', style: GoogleFonts.syne(fontSize: 24, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 14),
                  // Search
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
                    child: Row(
                      children: [
                        const Icon(Icons.search, size: 16, color: AppTheme.text3),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            onChanged: (v) => setState(() => _search = v),
                            style: GoogleFonts.dmSans(fontSize: 13, color: AppTheme.text),
                            decoration: InputDecoration(
                              hintText: 'Search keyword, date, source...',
                              hintStyle: TextStyle(color: AppTheme.text3, fontSize: 13),
                              border: InputBorder.none, isDense: true, contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                        if (_search.isNotEmpty)
                          GestureDetector(onTap: () => setState(() => _search = ''), child: const Icon(Icons.close, size: 14, color: AppTheme.text3)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  TabBar(
                    controller: _tabs,
                    tabs: const [Tab(text: 'All'), Tab(text: 'Documents')],
                    labelStyle: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600),
                    unselectedLabelColor: AppTheme.text2,
                    labelColor: AppTheme.accent,
                    indicatorColor: AppTheme.accent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: AppTheme.border,
                  ),
                ],
              ),
            ),

            // Body
            Expanded(
              child: TabBarView(
                controller: _tabs,
                children: [
                  _AllTab(search: _search),
                  _DocsTab(selectedSrc: _selectedSrc, onSrcTap: (s) => setState(() => _selectedSrc = _selectedSrc == s ? null : s)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AllTab extends StatelessWidget {
  final String search;
  const _AllTab({required this.search});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final dateLabels = ['Today', 'Yesterday', '2 days ago', '3 days ago', '4 days ago', '5 days ago', '6 days ago', '7 days ago', '8 days ago', '9 days ago'];

    List<Newsletter> filtered = search.isEmpty ? newsletters : newsletters.where((n) =>
      n.name.toLowerCase().contains(search.toLowerCase()) ||
      n.headline.toLowerCase().contains(search.toLowerCase()) ||
      n.tags.any((t) => t.toLowerCase().contains(search.toLowerCase()))
    ).toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: search.isEmpty ? dateLabels.length : 1,
      itemBuilder: (ctx, di) {
        final items = search.isEmpty
          ? (di == 0 ? filtered : filtered.take(4).toList())
          : filtered;
        if (items.isEmpty) return const SizedBox();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (search.isEmpty) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(children: [
                  Text(dateLabels[di], style: GoogleFonts.robotoMono(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.text2)),
                  const SizedBox(width: 8),
                  Expanded(child: Divider(color: AppTheme.border, height: 1)),
                ]),
              ),
            ],
            ...items.map((n) => _LibItem(newsletter: n, state: state)),
          ],
        );
      },
    );
  }
}

class _LibItem extends StatelessWidget {
  final Newsletter newsletter;
  final AppState state;
  const _LibItem({required this.newsletter, required this.state});

  Color get _color {
    try { return Color(int.parse(newsletter.color.replaceFirst('#', '0xFF'))); }
    catch (_) { return AppTheme.accent; }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReaderScreen(newsletter: newsletter))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
        child: Row(
          children: [
            Container(width: 8, height: 8, decoration: BoxDecoration(color: _color, shape: BoxShape.circle)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(newsletter.name, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600)),
                  Text(newsletter.headline, style: TextStyle(fontSize: 12, color: AppTheme.text2), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            Text(state.isCompleted(newsletter.id) ? '✅' : '⬜', style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

class _DocsTab extends StatelessWidget {
  final String? selectedSrc;
  final Function(String) onSrcTap;
  const _DocsTab({required this.selectedSrc, required this.onSrcTap});

  static const sources = [
    {'id': 'ET',    'name': 'Economic Times',   'type': 'Daily PDF',     'color': 0xFFE65100},
    {'id': 'TOI',   'name': 'Times of India',    'type': 'Daily PDF',     'color': 0xFFC62828},
    {'id': 'WEEK',  'name': 'The Week',           'type': 'Weekly',        'color': 0xFF1565C0},
    {'id': 'OM',    'name': 'Outlook Money',      'type': 'Monthly',       'color': 0xFF2E7D32},
    {'id': 'OB',    'name': 'Outlook Business',   'type': 'Monthly',       'color': 0xFF6A1B9A},
    {'id': 'HINDU', 'name': 'The Hindu',           'type': 'Daily folder',  'color': 0xFFB71C1C},
    {'id': 'VK',    'name': 'Vijaya Karnataka',    'type': 'Daily folder',  'color': 0xFFE65100},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: sources.map((s) => GestureDetector(
        onTap: () => onSrcTap(s['id'] as String),
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
          child: Row(
            children: [
              Container(width: 8, height: 8, decoration: BoxDecoration(color: Color(s['color'] as int), shape: BoxShape.circle)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s['name'] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600)),
                    Text(s['type'] as String, style: TextStyle(fontSize: 11, color: Color(s['color'] as int).withOpacity(0.7))),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: AppTheme.accent, size: 18),
            ],
          ),
        ),
      )).toList(),
    );
  }
}
