import 'package:fpdart/fpdart.dart';
import 'package:chorus/core/errors/failures.dart';

typedef FutureEither<T> = Future<Either<Failure, T>>;
typedef FutureVoid = Future<Either<Failure, void>>;
