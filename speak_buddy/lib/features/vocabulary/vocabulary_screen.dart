import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_typography.dart';
import '../../core/models/vocabulary_word.dart';
import 'widgets/word_card.dart';

/// Vocabulary screen with tabs: New Words, Saved Words, Difficult Words.
class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({super.key});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Mock vocabulary data
  final _newWords = [
    VocabularyWord(
      id: '1',
      word: 'eloquent',
      meaning: 'Fluent or persuasive in speaking or writing.',
      sampleSentence: 'She gave an eloquent speech at the conference.',
      phonetic: '/ˈɛləkwənt/',
      difficulty: WordDifficulty.medium,
      category: WordCategory.newWord,
      learnedAt: DateTime.now(),
    ),
    VocabularyWord(
      id: '2',
      word: 'serendipity',
      meaning: 'The occurrence of events by chance in a happy way.',
      sampleSentence: 'Finding that book was pure serendipity.',
      phonetic: '/ˌsɛrənˈdɪpɪti/',
      difficulty: WordDifficulty.hard,
      category: WordCategory.newWord,
      learnedAt: DateTime.now(),
    ),
    VocabularyWord(
      id: '3',
      word: 'ambiguous',
      meaning: 'Open to more than one interpretation.',
      sampleSentence: 'The instructions were ambiguous and confusing.',
      phonetic: '/æmˈbɪɡjuəs/',
      difficulty: WordDifficulty.medium,
      category: WordCategory.newWord,
      learnedAt: DateTime.now(),
    ),
  ];

  final _savedWords = [
    VocabularyWord(
      id: '4',
      word: 'sonnet',
      meaning: 'A poem of fourteen lines.',
      sampleSentence: 'Shakespeare wrote many famous sonnets.',
      phonetic: '/ˈsɒnɪt/',
      difficulty: WordDifficulty.easy,
      category: WordCategory.saved,
      isSaved: true,
      learnedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    VocabularyWord(
      id: '5',
      word: 'conundrum',
      meaning: 'A confusing and difficult problem or question.',
      sampleSentence: 'The budget deficit is a real conundrum.',
      phonetic: '/kəˈnʌndrəm/',
      difficulty: WordDifficulty.hard,
      category: WordCategory.saved,
      isSaved: true,
      learnedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  final _difficultWords = [
    VocabularyWord(
      id: '6',
      word: 'onomatopoeia',
      meaning: 'The formation of a word from a sound associated with it.',
      sampleSentence: '"Buzz" and "hiss" are examples of onomatopoeia.',
      phonetic: '/ˌɒnəˌmætəˈpiːə/',
      difficulty: WordDifficulty.hard,
      category: WordCategory.difficult,
      learnedAt: DateTime.now().subtract(const Duration(days: 3)),
      reviewCount: 4,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Vocabulary'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            margin: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenHorizontal,
            ),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textTertiary,
              labelStyle: AppTypography.labelMedium,
              tabs: const [
                Tab(text: 'New Words'),
                Tab(text: 'Saved'),
                Tab(text: 'Difficult'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _WordList(words: _newWords),
          _WordList(words: _savedWords),
          _WordList(words: _difficultWords),
        ],
      ),
    );
  }
}

class _WordList extends StatelessWidget {
  final List<VocabularyWord> words;
  const _WordList({required this.words});

  @override
  Widget build(BuildContext context) {
    if (words.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(LucideIcons.bookOpen, size: 48, color: AppColors.primary),
            const SizedBox(height: AppSpacing.md),
            Text(
              'No words yet',
              style: AppTypography.headlineSmall,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Start a conversation to discover new words!',
              style: AppTypography.bodyMedium,
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
      itemCount: words.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) => WordCard(word: words[index]),
    );
  }
}
