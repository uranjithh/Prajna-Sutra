import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/models.dart';
import '../theme.dart';

class NewsletterCard extends StatelessWidget {
  final Newsletter newsletter;
  final bool isDone;
  final VoidCallback onTap;
  final VoidCallback onPlay;

  const NewsletterCard({
    super.key,
    required this.newsletter,
    required this.isDone,
    required this.onTap,
    required this.onPlay,
  });

  Color get _color {
    try {
      return Color(int.parse(newsletter.color.replaceFirst('#', '0xFF')));
    } catch (_) {
      return AppTheme.accent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: isDone ? 0.65 : 1.0,
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.border),
          ),
          child: Row(
            children: [
              // Accent bar
              Container(
                width: 3,
                height: 80,
                decoration: BoxDecoration(
                  color: _color,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(18),
                    bottomLeft: Radius.circular(18),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Dot
              Container(
                width: 9, height: 9,
                decoration: BoxDecoration(color: _color, shape: BoxShape.circle),
              ),

              const SizedBox(width: 10),

              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(newsletter.source,
                        style: GoogleFonts.dmSans(
                          fontSize: 10, fontWeight: FontWeight.w700,
                          color: _color, letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(newsletter.headline,
                        style: GoogleFonts.syne(fontSize: 14, fontWeight: FontWeight.w700, height: 1.35),
                        maxLines: 2, overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6, runSpacing: 4,
                        children: [
                          _Pill('⏱ ${newsletter.readTime}min'),
                          _DiffPill(newsletter.difficulty),
                          if (newsletter.autoAudio) _Pill('🔊 AUTO', color: AppTheme.accent.withOpacity(0.15), textColor: AppTheme.accent),
                          if (!isDone) _UnreadDot() else _Pill('✅ Done', color: AppTheme.green.withOpacity(0.1), textColor: AppTheme.green),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Right
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    Text(newsletter.time, style: GoogleFonts.robotoMono(fontSize: 10, color: AppTheme.text3)),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: onPlay,
                      child: Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(
                          color: AppTheme.card2,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.border),
                        ),
                        child: const Icon(Icons.play_arrow_rounded, size: 14, color: AppTheme.text2),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final Color? color;
  final Color? textColor;
  const _Pill(this.text, {this.color, this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color ?? AppTheme.card2,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(text, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w600, color: textColor ?? AppTheme.text2)),
    );
  }
}

class _DiffPill extends StatelessWidget {
  final String diff;
  const _DiffPill(this.diff);

  @override
  Widget build(BuildContext context) {
    switch (diff) {
      case 'easy': return _Pill('🟢 Easy', color: AppTheme.green.withOpacity(0.1), textColor: AppTheme.green);
      case 'medium': return _Pill('🟡 Medium', color: AppTheme.accent2.withOpacity(0.1), textColor: AppTheme.accent2);
      default: return _Pill('🔴 Deep', color: AppTheme.red.withOpacity(0.1), textColor: AppTheme.red);
    }
  }
}

class _UnreadDot extends StatelessWidget {
  const _UnreadDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7, height: 7,
      decoration: BoxDecoration(
        color: AppTheme.accent,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: AppTheme.accent.withOpacity(0.8), blurRadius: 5)],
      ),
    );
  }
}
