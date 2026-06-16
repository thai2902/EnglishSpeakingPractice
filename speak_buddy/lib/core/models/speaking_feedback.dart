/// Feedback from a speaking session, including pronunciation scores
/// and coaching suggestions from Bara.
class SpeakingFeedback {
  /// Pronunciation scores (0–100).
  final double overallScore;
  final double clarity;
  final double intonation;
  final double stress;
  final double speed;

  /// Fluency metrics.
  final double fluencyScore;
  final int wordsPerMinute;
  final int fillerWordCount;
  final double averageSentenceLength;

  /// Grammar & vocabulary.
  final double grammarScore;
  final double vocabularyScore;
  final List<GrammarCorrection> corrections;
  final List<String> naturalPhrasingSuggestions;

  /// Bara's coaching summary.
  final List<String> strengths;
  final List<String> improvements;
  final String? nextChallenge;

  const SpeakingFeedback({
    this.overallScore = 0,
    this.clarity = 0,
    this.intonation = 0,
    this.stress = 0,
    this.speed = 0,
    this.fluencyScore = 0,
    this.wordsPerMinute = 0,
    this.fillerWordCount = 0,
    this.averageSentenceLength = 0,
    this.grammarScore = 0,
    this.vocabularyScore = 0,
    this.corrections = const [],
    this.naturalPhrasingSuggestions = const [],
    this.strengths = const [],
    this.improvements = const [],
    this.nextChallenge,
  });

  /// Generate sample feedback for demo/mock purposes.
  static SpeakingFeedback sample() {
    return const SpeakingFeedback(
      overallScore: 82.5,
      clarity: 85,
      intonation: 78,
      stress: 80,
      speed: 75,
      fluencyScore: 72,
      wordsPerMinute: 120,
      fillerWordCount: 3,
      averageSentenceLength: 8.5,
      grammarScore: 87.3,
      vocabularyScore: 81.9,
      corrections: [
        GrammarCorrection(
          original: 'I go to store yesterday',
          corrected: 'I went to the store yesterday',
          explanation: 'Use past tense "went" for past actions',
        ),
      ],
      naturalPhrasingSuggestions: [
        'Instead of "very good", try "excellent" or "outstanding"',
        'Try using "I\'d like to" instead of "I want to"',
      ],
      strengths: [
        'Great use of vocabulary variety',
        'Good conversation flow and topic transitions',
        'Clear pronunciation of difficult words',
      ],
      improvements: [
        'Watch your past tense verb forms',
        'Try to reduce filler words like "um" and "uh"',
        'Work on intonation in questions',
      ],
      nextChallenge: 'Try a Job Interview scenario to practice formal English',
    );
  }
}

/// A specific grammar correction identified in user speech.
class GrammarCorrection {
  final String original;
  final String corrected;
  final String explanation;

  const GrammarCorrection({
    required this.original,
    required this.corrected,
    required this.explanation,
  });
}
