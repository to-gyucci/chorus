import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chorus/features/songs/domain/entities/flashcard.dart';
import 'package:chorus/features/songs/presentation/providers/songs_provider.dart';
import 'package:chorus/features/songs/presentation/providers/flashcards_state.dart';
import 'package:chorus/features/songs/presentation/widgets/flashcard_widget.dart';

class FlashcardPage extends ConsumerStatefulWidget {
  final String songId;
  final String songTitle;

  const FlashcardPage({
    required this.songId,
    required this.songTitle,
    super.key,
  });

  @override
  ConsumerState<FlashcardPage> createState() => _FlashcardPageState();
}

class _FlashcardPageState extends ConsumerState<FlashcardPage> {
  int _currentIndex = 0;
  Difficulty? _selectedDifficulty;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref
          .read(flashcardsProvider.notifier)
          .loadFlashcardsBySongId(widget.songId);
    });
  }

  List<Flashcard> _filterByDifficulty(List<Flashcard> flashcards) {
    if (_selectedDifficulty == null) return flashcards;
    return flashcards
        .where((f) => f.difficulty == _selectedDifficulty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final flashcardsState = ref.watch(flashcardsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.songTitle),
        actions: [
          PopupMenuButton<Difficulty?>(
            icon: const Icon(Icons.filter_list),
            onSelected: (value) {
              setState(() {
                _selectedDifficulty = value;
                _currentIndex = 0;
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: null,
                child: Text('All'),
              ),
              const PopupMenuItem(
                value: Difficulty.beginner,
                child: Text('Beginner'),
              ),
              const PopupMenuItem(
                value: Difficulty.intermediate,
                child: Text('Intermediate'),
              ),
              const PopupMenuItem(
                value: Difficulty.advanced,
                child: Text('Advanced'),
              ),
            ],
          ),
        ],
      ),
      body: _buildBody(flashcardsState),
    );
  }

  Widget _buildBody(FlashcardsState state) {
    return switch (state) {
      FlashcardsStateInitial() =>
        const Center(child: Text('Loading flashcards...')),
      FlashcardsStateLoading() =>
        const Center(child: CircularProgressIndicator()),
      FlashcardsStateLoaded(:final flashcards) =>
        _buildFlashcardContent(flashcards),
      FlashcardsStateError(:final message) => _buildError(message),
    };
  }

  Widget _buildFlashcardContent(List<Flashcard> flashcards) {
    final filtered = _filterByDifficulty(flashcards);

    if (filtered.isEmpty) {
      return const Center(child: Text('No flashcards found'));
    }

    return Column(
      children: [
        // Progress indicator
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              LinearProgressIndicator(
                value: ((_currentIndex + 1) / filtered.length),
              ),
              const SizedBox(height: 8),
              Text(
                '${_currentIndex + 1} / ${filtered.length}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              if (_selectedDifficulty != null)
                Chip(
                  label: Text(_selectedDifficulty!.name),
                  onDeleted: () {
                    setState(() {
                      _selectedDifficulty = null;
                      _currentIndex = 0;
                    });
                  },
                ),
            ],
          ),
        ),

        // Flashcard
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FlashcardWidget(
              flashcard: filtered[_currentIndex],
            ),
          ),
        ),

        // Navigation buttons
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: _currentIndex > 0
                    ? () {
                        setState(() {
                          _currentIndex--;
                        });
                      }
                    : null,
                icon: const Icon(Icons.arrow_back),
                label: const Text('Previous'),
              ),
              ElevatedButton.icon(
                onPressed: _currentIndex < filtered.length - 1
                    ? () {
                        setState(() {
                          _currentIndex++;
                        });
                      }
                    : null,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Next'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              ref
                  .read(flashcardsProvider.notifier)
                  .loadFlashcardsBySongId(widget.songId);
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
