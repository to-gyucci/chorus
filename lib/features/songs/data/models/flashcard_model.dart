import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:chorus/features/songs/domain/entities/flashcard.dart';

part 'flashcard_model.freezed.dart';
part 'flashcard_model.g.dart';

@Freezed()
abstract class FlashcardModel with _$FlashcardModel {
  const FlashcardModel._();

  const factory FlashcardModel({
    required String id,
    @JsonKey(name: 'song_id') required String songId,
    required String expression,
    required String meaning,
    required String example,
    required String context,
    required String difficulty,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _FlashcardModel;

  factory FlashcardModel.fromJson(Map<String, dynamic> json) =>
      _$FlashcardModelFromJson(json);

  Flashcard toEntity() {
    return Flashcard(
      id: id,
      songId: songId,
      expression: expression,
      meaning: meaning,
      example: example,
      context: context,
      difficulty: Difficulty.fromString(difficulty),
      createdAt: createdAt,
    );
  }
}
