/// Difficulty level for vocabulary words.
enum WordDifficulty { easy, medium, hard }

/// Category of how the word was collected.
enum WordCategory { newWord, saved, difficult }

/// A vocabulary word mined from conversations or suggested by Bara.
class VocabularyWord {
  final String id;
  final String word;
  final String meaning;
  final String? sampleSentence;
  final String? phonetic;
  final WordDifficulty difficulty;
  final WordCategory category;
  final bool isSaved;
  final DateTime learnedAt;
  final int reviewCount;

  const VocabularyWord({
    required this.id,
    required this.word,
    required this.meaning,
    this.sampleSentence,
    this.phonetic,
    this.difficulty = WordDifficulty.medium,
    this.category = WordCategory.newWord,
    this.isSaved = false,
    required this.learnedAt,
    this.reviewCount = 0,
  });

  VocabularyWord copyWith({
    WordCategory? category,
    bool? isSaved,
    int? reviewCount,
  }) {
    return VocabularyWord(
      id: id,
      word: word,
      meaning: meaning,
      sampleSentence: sampleSentence,
      phonetic: phonetic,
      difficulty: difficulty,
      category: category ?? this.category,
      isSaved: isSaved ?? this.isSaved,
      learnedAt: learnedAt,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }
}
