import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../models/models.dart';
import '../services/app_state.dart';
import 'score_screen.dart';

class QuizScreen extends StatefulWidget {
  final Newsletter newsletter;
  const QuizScreen({super.key, required this.newsletter});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  int _qIndex = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;
  bool _showHeart = false;

  late AnimationController _shakeCtrl;
  late Animation<double> _shakeAnim;
  late AnimationController _heartCtrl;
  late Animation<double> _heartAnim;

  @override
  void initState() {
    super.initState();
    _shakeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _shakeAnim = Tween<double>(begin: 0, end: 1).animate(_shakeCtrl);

    _heartCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _heartAnim = CurvedAnimation(parent: _heartCtrl, curve: Curves.elasticOut);
  }

  @override
  void dispose() {
    _shakeCtrl.dispose();
    _heartCtrl.dispose();
    super.dispose();
  }

  void _answer(int idx) {
    if (_answered) return;
    final correct = widget.newsletter.quiz[_qIndex].correctIndex;
    final isCorrect = idx == correct;

    setState(() { _selected = idx; _answered = true; });
    context.read<AppState>().recordQuizAnswer(isCorrect);

    if (isCorrect) {
      _score++;
      HapticFeedback.lightImpact();
      setState(() => _showHeart = true);
      _heartCtrl.forward(from: 0);
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) setState(() => _showHeart = false);
      });
    } else {
      HapticFeedback.heavyImpact();
      _shakeCtrl.forward(from: 0);
    }

    Future.delayed(const Duration(milliseconds: 1100), () {
      if (!mounted) return;
      if (_qIndex < widget.newsletter.quiz.length - 1) {
        setState(() { _qIndex++; _selected = null; _answered = false; });
      } else {
        _finish();
      }
    });
  }

  void _finish() {
    context.read<AppState>().quizScore = _score;
    Navigator.pushReplacement(context, MaterialPageRoute(
      builder: (_) => ScoreScreen(newsletter: widget.newsletter, score: _score),
    ));
  }

  Color _optColor(int idx) {
    if (!_answered) return AppTheme.card;
    final correct = widget.newsletter.quiz[_qIndex].correctIndex;
    if (idx == correct) return AppTheme.green.withOpacity(0.15);
    if (idx == _selected && idx != correct) return AppTheme.red.withOpacity(0.15);
    return AppTheme.card;
  }

  Color _optBorder(int idx) {
    if (!_answered) return AppTheme.border;
    final correct = widget.newsletter.quiz[_qIndex].correctIndex;
    if (idx == correct) return AppTheme.green;
    if (idx == _selected && idx != correct) return AppTheme.red;
    return AppTheme.border;
  }

  Color get _srcColor {
    try { return Color(int.parse(widget.newsletter.color.replaceFirst('#', '0xFF'))); }
    catch (_) { return AppTheme.accent; }
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.newsletter.quiz[_qIndex];
    final total = widget.newsletter.quiz.length;
    final letters = ['A', 'B', 'C', 'D'];

    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.newsletter.name, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: _srcColor, letterSpacing: 1)),
                      Text('Q${_qIndex + 1} of $total', style: GoogleFonts.robotoMono(fontSize: 12, color: AppTheme.text2)),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Progress
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: _qIndex / total,
                      backgroundColor: AppTheme.border,
                      valueColor: AlwaysStoppedAnimation(AppTheme.accent),
                      minHeight: 4,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Brain
                  const Center(child: Text('🧠', style: TextStyle(fontSize: 44))),
                  const SizedBox(height: 14),

                  // Question
                  Center(
                    child: Text(q.question,
                      style: GoogleFonts.syne(fontSize: 19, fontWeight: FontWeight.w700, height: 1.4),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Options grid
                  Expanded(
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.6,
                      ),
                      itemCount: q.options.length,
                      itemBuilder: (ctx, i) {
                        final isWrong = _answered && _selected == i && i != q.correctIndex;
                        return AnimatedBuilder(
                          animation: _shakeAnim,
                          builder: (ctx, child) {
                            final offset = isWrong ? (_shakeAnim.value * 8) * ((_shakeAnim.value * 10).round().isEven ? 1 : -1) : 0.0;
                            return Transform.translate(offset: Offset(offset, 0), child: child);
                          },
                          child: GestureDetector(
                            onTap: () => _answer(i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              decoration: BoxDecoration(
                                color: _optColor(i),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: _optBorder(i), width: 1.5),
                              ),
                              alignment: Alignment.center,
                              padding: const EdgeInsets.all(10),
                              child: Text(
                                '${letters[i]}. ${q.options[i]}',
                                style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w500, height: 1.4, color: AppTheme.text),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Korean heart overlay
            if (_showHeart)
              AnimatedBuilder(
                animation: _heartAnim,
                builder: (ctx, _) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.scale(
                        scale: _heartAnim.value,
                        child: const Text('🫀', style: TextStyle(fontSize: 88)),
                      ),
                      const SizedBox(height: 8),
                      Opacity(
                        opacity: _heartAnim.value.clamp(0.0, 1.0),
                        child: Text('정답이에요! · Correct!',
                          style: GoogleFonts.syne(fontSize: 20, fontWeight: FontWeight.w800, color: const Color(0xFFFF6B9D)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
