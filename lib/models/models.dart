class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  factory QuizQuestion.fromMap(Map<String, dynamic> m) => QuizQuestion(
    question: m['q'],
    options: List<String>.from(m['opts']),
    correctIndex: m['ans'],
  );
}

class Newsletter {
  final int id;
  final String name;
  final String source;
  final String color;
  final bool autoAudio;
  final List<String> categories;
  final String difficulty;
  final String time;
  final int readTime;
  final String headline;
  final String content;
  final String summary;
  final List<String> tags;
  final List<QuizQuestion> quiz;

  const Newsletter({
    required this.id,
    required this.name,
    required this.source,
    required this.color,
    required this.autoAudio,
    required this.categories,
    required this.difficulty,
    required this.time,
    required this.readTime,
    required this.headline,
    required this.content,
    required this.summary,
    required this.tags,
    required this.quiz,
  });

  bool get isWeekly => ['Bloomberg Businessweek', 'Inc42 Weekly Brief',
    'The Checkout by Inc42', 'Inc42 Markets',
    'The Outline by Inc42', 'ORF Weekly', 'The Diplomat'].contains(name);
}

class GlossaryWord {
  final String term;
  final String definition;
  final String color;
  final DateTime savedAt;

  GlossaryWord({
    required this.term,
    required this.definition,
    required this.color,
    DateTime? savedAt,
  }) : savedAt = savedAt ?? DateTime.now();
}

class SavedInsight {
  final String text;
  final String source;
  final DateTime savedAt;

  SavedInsight({
    required this.text,
    required this.source,
    DateTime? savedAt,
  }) : savedAt = savedAt ?? DateTime.now();
}
