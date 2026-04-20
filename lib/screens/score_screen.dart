import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import '../theme.dart';
import '../models/models.dart';
import '../services/app_state.dart';
import 'reader_screen.dart';
import 'main_shell.dart';

class ScoreScreen extends StatefulWidget {
  final Newsletter newsletter;
  final int score;
  const ScoreScreen({super.key, required this.newsletter, required this.score});

  @override
  State<ScoreScreen> createState() => _ScoreScreenState();
}

class _ScoreScreenState extends State<ScoreScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;
  late ConfettiController _confetti;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _scale = CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut);
    _confetti = ConfettiController(duration: const Duration(seconds: 3));
    _ctrl.forward();

    final passed = widget.score >= 4;
    if (passed) {
      context.read<AppState>().markComplete(widget.newsletter.id);
      _confetti.play();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _confetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final passed = widget.score >= 4;
    final pts = passed ? widget.score * 10 : 0;

    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: Stack(
          children: [
            // Confetti
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confetti,
                blastDirectionality: BlastDirectionality.explosive,
                colors: const [AppTheme.accent, Color(0xFFA78BFA), AppTheme.green, AppTheme.accent2],
                numberOfParticles: 30,
              ),
            ),

            // Content
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(28),
                child: Column(
                  children: [
                    // Trophy
                    ScaleTransition(
                      scale: _scale,
                      child: Text(
                        widget.score == 5 ? '🏆' : widget.score == 4 ? '🥇' : '📖',
                        style: const TextStyle(fontSize: 72),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Title
                    Text(
                      widget.score == 5 ? 'Perfect! Mastermind!' : widget.score == 4 ? 'Great Job!' : widget.score == 3 ? 'Almost There!' : 'Need More Reading!',
                      style: GoogleFonts.syne(fontSize: 26, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(widget.newsletter.name, style: TextStyle(fontSize: 13, color: AppTheme.text2)),
                    const SizedBox(height: 20),

                    // Hearts
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (i) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(i < widget.score ? '🫀' : '🤍', style: const TextStyle(fontSize: 28)),
                      )),
                    ),
                    const SizedBox(height: 20),

                    // Stats
                    Row(
                      children: [
                        _Stat('${widget.score}/5', 'Score'),
                        const SizedBox(width: 10),
                        _Stat('🔥 ${state.streak}', 'Streak', color: AppTheme.accent2),
                        const SizedBox(width: 10),
                        _Stat('+$pts', 'Points', color: AppTheme.green),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Fail message
                    if (!passed) ...[
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppTheme.red.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.red.withOpacity(0.3)),
                        ),
                        child: Text(
                          'You need at least 4/5 to complete. Re-read and try again — no shortcuts! 💪',
                          style: TextStyle(fontSize: 13, color: AppTheme.red, height: 1.5),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ReaderScreen(newsletter: widget.newsletter))),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppTheme.red,
                            side: const BorderSide(color: AppTheme.red),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: Text('📖 Re-read & Retry', style: GoogleFonts.syne(fontSize: 15, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],

                    // Pass actions
                    if (passed) ...[
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('📤 Scored ${widget.score}/5 on ${widget.newsletter.name}! 🧠🔥'), backgroundColor: AppTheme.card2),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.text,
                                side: const BorderSide(color: AppTheme.border2),
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                              ),
                              child: const Text('📤 Share'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton(
                              onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainShell()), (_) => false),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.accent,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                elevation: 0,
                              ),
                              child: Text('Next Newsletter →', style: GoogleFonts.syne(fontWeight: FontWeight.w700)),
                            ),
                          ),
                        ],
                      ),
                    ],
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

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  final Color? color;
  const _Stat(this.value, this.label, {this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.border)),
        child: Column(
          children: [
            Text(value, style: GoogleFonts.syne(fontSize: 20, fontWeight: FontWeight.w800, color: color ?? AppTheme.text)),
            const SizedBox(height: 3),
            Text(label, style: TextStyle(fontSize: 11, color: AppTheme.text2)),
          ],
        ),
      ),
    );
  }
}
