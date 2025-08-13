import '../../../../core/error/failures.dart';
import '../entities/coffee_image.dart';

abstract class CoffeeRepository {
  Future<Either<Failure, CoffeeImage>> getRandomCoffee();
  Future<Either<Failure, CoffeeImage>> saveCoffeeImage(CoffeeImage coffeeImage);
  Future<Either<Failure, List<CoffeeImage>>> getSavedCoffeeImages();
}

// Custom Either implementation for error handling
class Either<L, R> {

  const Either.left(L value)
      : _left = value,
        _right = null,
        _isLeft = true;

  const Either.right(R value)
      : _left = null,
        _right = value,
        _isLeft = false;
  final L? _left;
  final R? _right;
  final bool _isLeft;

  bool get isLeft => _isLeft;
  bool get isRight => !_isLeft;

  L get left => _left!;
  R get right => _right!;

  T fold<T>(T Function(L) leftFn, T Function(R) rightFn) => _isLeft ? leftFn(_left!) : rightFn(_right!);
}