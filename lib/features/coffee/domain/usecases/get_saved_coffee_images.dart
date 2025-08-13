import '../../../../core/error/failures.dart';
import '../entities/coffee_image.dart';
import '../repositories/coffee_repository.dart';

class GetSavedCoffeeImages {
  const GetSavedCoffeeImages(this.repository);

  final CoffeeRepository repository;

  Future<Either<Failure, List<CoffeeImage>>> call() async => await repository.getSavedCoffeeImages();
}