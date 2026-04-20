import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';
import 'main_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _ctrl = PageController();
  int _page = 0;

  final _slides = [
    _Slide(
      emoji: '🧠',
      title: 'Prajna Sutra',
      subtitle: 'Your personal knowledge weapon.\nRead everything. Know everything.\nAnswer anything. Every single day.',
      btnText: "Let's Begin →",
    ),
    _Slide(
      emoji: '🎯',
      title: 'What will you master?',
      subtitle: 'Markets · Finance · Startups\nGeopolitics · Business · Current Affairs',
      btnText: 'Continue →',
      showInterests: true,
    ),
    _Slide(
      emoji: '🔥',
      title: 'Read. Quiz. Grow.',
      subtitle: 'No shortcuts. No skipping.\nComplete every newsletter, pass every quiz.\nBuild your streak. Become unstoppable.',
      btnText: 'Start My Journey 🚀',
    ),
  ];

  void _next() {
    if (_page < _slides.length - 1) {
      _ctrl.nextPage(duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
    if (mounted) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: PageView.builder(
          controller: _ctrl,
          onPageChanged: (i) => setState(() => _page = i),
          itemCount: _slides.length,
          itemBuilder: (ctx, i) => _buildSlide(_slides[i]),
        ),
      ),
    );
  }

  Widget _buildSlide(_Slide slide) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          Container(
            width: 100, height: 100,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppTheme.accent, Color(0xFFA78BFA)],
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [BoxShadow(color: AppTheme.accent.withOpacity(0.4), blurRadius: 40, offset: const Offset(0, 16))],
            ),
            child: Center(child: Text(slide.emoji, style: const TextStyle(fontSize: 44))),
          ),
          const SizedBox(height: 32),

          // Title
          Text(
            slide.title,
            style: GoogleFonts.syne(fontSize: 32, fontWeight: FontWeight.w800, color: AppTheme.text),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          // Subtitle
          Text(
            slide.subtitle,
            style: TextStyle(fontSize: 16, color: AppTheme.text2, height: 1.6),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),

          // Dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_slides.length, (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: i == _page ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == _page ? AppTheme.accent : AppTheme.text3,
                borderRadius: BorderRadius.circular(3),
              ),
            )),
          ),
          const SizedBox(height: 32),

          // Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _next,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                elevation: 0,
              ),
              child: Text(slide.btnText, style: GoogleFonts.syne(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}

class _Slide {
  final String emoji;
  final String title;
  final String subtitle;
  final String btnText;
  final bool showInterests;
  const _Slide({required this.emoji, required this.title, required this.subtitle, required this.btnText, this.showInterests = false});
}
