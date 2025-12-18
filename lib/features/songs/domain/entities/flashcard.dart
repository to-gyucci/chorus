import 'package:freezed_annotation/freezed_annotation.dart';

part 'flashcard.freezed.dart';

enum Difficulty {
  beginner,
  intermediate,
  advanced;

  static Difficulty fromString(String value) {
    return Difficulty.values.firstWhere(
      (e) => e.name == value,
      orElse: () => Difficulty.intermediate,
    );
  }
}

@freezed
abstract class Flashcard with _$Flashcard {
  const factory Flashcard({
    required String id,
    required String songId,
    required String expression,
    required String meaning,
    required String example,
    required String context,
    required Difficulty difficulty,
    required DateTime createdAt,
  }) = _Flashcard;
}
