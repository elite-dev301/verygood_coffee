import '../../../../core/error/failures.dart';
import '../entities/coffee_image.dart';
import '../repositories/coffee_repository.dart';

class SaveCoffeeImage {
  const SaveCoffeeImage(this.repository);

  final CoffeeRepository repository;

  Future<Either<Failure, CoffeeImage>> call(CoffeeImage coffeeImage) async => await repository.saveCoffeeImage(coffeeImage);
}