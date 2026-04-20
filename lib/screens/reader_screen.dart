import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../models/models.dart';
import '../services/app_state.dart';
import '../services/claude_service.dart';
import '../services/tts_service.dart';
import 'quiz_screen.dart';

class ReaderScreen extends StatefulWidget {
  final Newsletter newsletter;
  const ReaderScreen({super.key, required this.newsletter});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  double _fontSize = 15;
  bool _showSummary = false;
  String _summary = '';
  bool _loadingSummary = false;
  bool _bookmarked = false;
  double _scrollProgress = 0;
  final ScrollController _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    final state = context.read<AppState>();
    _bookmarked = state.isSaved(widget.newsletter.id);
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.dispose();
    TTSService.stop();
    super.dispose();
  }

  void _onScroll() {
    if (_scroll.position.maxScrollExtent > 0) {
      setState(() => _scrollProgress = _scroll.offset / _scroll.position.maxScrollExtent);
    }
  }

  Future<void> _loadSummary() async {
    if (_summary.isNotEmpty) {
      setState(() => _showSummary = !_showSummary);
      return;
    }
    setState(() { _showSummary = true; _loadingSummary = true; });
    try {
      final result = await ClaudeService.summarise(widget.newsletter.content);
      setState(() { _summary = result; _loadingSummary = false; });
    } catch (_) {
      setState(() { _summary = widget.newsletter.summary; _loadingSummary = false; });
    }
  }

  void _toggleAudio() {
    if (TTSService.isPlaying) {
      TTSService.stop();
    } else {
      TTSService.speak(widget.newsletter.content, speed: context.read<AppState>().ttsSpeed);
    }
    setState(() {});
  }

  void _toggleBookmark() {
    context.read<AppState>().toggleSave(widget.newsletter.id);
    setState(() => _bookmarked = !_bookmarked);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_bookmarked ? '❤️ Saved to Library!' : 'Removed from saved'), duration: const Duration(seconds: 2), backgroundColor: AppTheme.card2),
    );
  }

  Color get _color {
    try { return Color(int.parse(widget.newsletter.color.replaceFirst('#', '0xFF'))); }
    catch (_) { return AppTheme.accent; }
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
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () { TTSService.stop(); Navigator.pop(context); },
                    child: Container(
                      width: 34, height: 34,
                      decoration: BoxDecoration(color: AppTheme.card, shape: BoxShape.circle, border: Border.all(color: AppTheme.border)),
                      child: const Icon(Icons.arrow_back, size: 18, color: AppTheme.text),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(widget.newsletter.name,
                      style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: _color, letterSpacing: 1),
                    ),
                  ),
                  // Bookmark
                  GestureDetector(
                    onTap: _toggleBookmark,
                    child: Container(
                      width: 34, height: 34, margin: const EdgeInsets.only(left: 6),
                      decoration: BoxDecoration(
                        color: _bookmarked ? AppTheme.accent.withOpacity(0.15) : AppTheme.card,
                        shape: BoxShape.circle,
                        border: Border.all(color: _bookmarked ? AppTheme.accent : AppTheme.border),
                      ),
                      child: Icon(Icons.bookmark_rounded, size: 16, color: _bookmarked ? AppTheme.accent : AppTheme.text2),
                    ),
                  ),
                  // Audio
                  GestureDetector(
                    onTap: _toggleAudio,
                    child: Container(
                      width: 34, height: 34, margin: const EdgeInsets.only(left: 6),
                      decoration: BoxDecoration(color: AppTheme.card, shape: BoxShape.circle, border: Border.all(color: AppTheme.border)),
                      child: Icon(TTSService.isPlaying ? Icons.stop_rounded : Icons.volume_up_rounded, size: 16, color: AppTheme.text2),
                    ),
                  ),
                ],
              ),
            ),

            // Progress bar
            LinearProgressIndicator(
              value: _scrollProgress,
              backgroundColor: AppTheme.border,
              valueColor: AlwaysStoppedAnimation(_color),
              minHeight: 3,
            ),

            // Body
            Expanded(
              child: SingleChildScrollView(
                controller: _scroll,
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Font controls
                    Row(
                      children: [
                        _FontBtn('A−', () => setState(() => _fontSize = (_fontSize - 1).clamp(12, 22))),
                        const SizedBox(width: 8),
                        Text('Font Size', style: TextStyle(fontSize: 11, color: AppTheme.text2)),
                        const SizedBox(width: 8),
                        _FontBtn('A+', () => setState(() => _fontSize = (_fontSize + 1).clamp(12, 22))),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Title
                    Text(widget.newsletter.headline,
                      style: GoogleFonts.syne(fontSize: 20, fontWeight: FontWeight.w800, height: 1.3),
                    ),
                    const SizedBox(height: 12),

                    // Meta pills
                    Wrap(
                      spacing: 8, runSpacing: 6,
                      children: [
                        _MetaPill('⏱ ${widget.newsletter.readTime} min'),
                        _MetaPill('🎧 ${widget.newsletter.readTime + 1} min'),
                        _MetaPill(widget.newsletter.difficulty == 'easy' ? '🟢 Easy' : widget.newsletter.difficulty == 'medium' ? '🟡 Medium' : '🔴 Deep'),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Tags
                    Wrap(
                      spacing: 6, runSpacing: 6,
                      children: widget.newsletter.tags.map((t) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppTheme.card2, borderRadius: BorderRadius.circular(100), border: Border.all(color: AppTheme.border)),
                        child: Text(t, style: GoogleFonts.dmSans(fontSize: 11, color: AppTheme.text2)),
                      )).toList(),
                    ),
                    const SizedBox(height: 16),

                    // Summary button
                    GestureDetector(
                      onTap: _loadSummary,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 11),
                        decoration: BoxDecoration(
                          color: AppTheme.accent.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppTheme.accent.withOpacity(0.25)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('📋', style: TextStyle(fontSize: 14)),
                            const SizedBox(width: 6),
                            Text('Summary in 3 lines', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.accent)),
                          ],
                        ),
                      ),
                    ),

                    // Summary box
                    if (_showSummary) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppTheme.card,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.accent.withOpacity(0.25)),
                        ),
                        child: _loadingSummary
                          ? Row(children: [
                              SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.accent)),
                              const SizedBox(width: 10),
                              Text('AI summarising...', style: TextStyle(fontSize: 13, color: AppTheme.accent)),
                            ])
                          : Text(_summary, style: TextStyle(fontSize: 13, color: AppTheme.text2, height: 1.7)),
                      ),
                    ],
                    const SizedBox(height: 20),

                    // Article content
                    SelectableText(
                      widget.newsletter.content,
                      style: TextStyle(fontSize: _fontSize, color: AppTheme.text.withOpacity(0.85), height: 1.85),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Footer button
            Container(
              padding: const EdgeInsets.all(14),
              color: AppTheme.bg2,
              child: ElevatedButton(
                onPressed: () {
                  TTSService.stop();
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => QuizScreen(newsletter: widget.newsletter)));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: Text('Done Reading — Take Quiz 🧠', style: GoogleFonts.syne(fontSize: 15, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FontBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _FontBtn(this.label, this.onTap);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(color: AppTheme.card2, borderRadius: BorderRadius.circular(8), border: Border.all(color: AppTheme.border)),
        child: Text(label, style: GoogleFonts.dmSans(fontSize: 13, color: AppTheme.text)),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  final String text;
  const _MetaPill(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: AppTheme.card2, borderRadius: BorderRadius.circular(100)),
      child: Text(text, style: GoogleFonts.dmSans(fontSize: 11, color: AppTheme.text2)),
    );
  }
}
