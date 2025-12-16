import 'package:chorus/core/utils/typedef.dart';
import 'package:chorus/features/home/domain/entities/greeting.dart';

abstract class HomeRepository {
  FutureEither<Greeting> getGreeting();
}
