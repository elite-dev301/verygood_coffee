import '../../../../core/error/failures.dart';
import '../entities/coffee_image.dart';
import '../repositories/coffee_repository.dart';

class GetRandomCoffee {
  const GetRandomCoffee(this.repository);

  final CoffeeRepository repository;

  Future<Either<Failure, CoffeeImage>> call() async => await repository.getRandomCoffee();
}