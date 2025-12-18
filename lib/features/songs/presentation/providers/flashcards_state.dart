import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:chorus/features/songs/domain/entities/flashcard.dart';

part 'flashcards_state.freezed.dart';

@Freezed()
sealed class FlashcardsState with _$FlashcardsState {
  const factory FlashcardsState.initial() = FlashcardsStateInitial;
  const factory FlashcardsState.loading() = FlashcardsStateLoading;
  const factory FlashcardsState.loaded(List<Flashcard> flashcards) =
      FlashcardsStateLoaded;
  const factory FlashcardsState.error(String message) = FlashcardsStateError;
}
