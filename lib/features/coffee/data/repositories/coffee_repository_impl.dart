import '../../../../core/error/failures.dart';
import '../../domain/entities/coffee_image.dart';
import '../../domain/repositories/coffee_repository.dart';
import '../datasources/coffee_local_data_source.dart';
import '../datasources/coffee_remote_data_source.dart';
import '../models/coffee_image_model.dart';

class CoffeeRepositoryImpl implements CoffeeRepository {
  const CoffeeRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  final CoffeeRemoteDataSource remoteDataSource;
  final CoffeeLocalDataSource localDataSource;

  @override
  Future<Either<Failure, CoffeeImage>> getRandomCoffee() async {
    try {
      final coffeeImage = await remoteDataSource.getRandomCoffee();
      return Either.right(coffeeImage);
    } catch (e) {
      return Either.left(NetworkFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, CoffeeImage>> saveCoffeeImage(CoffeeImage coffeeImage) async {
    try {
      final coffeeImageModel = CoffeeImageModel.fromEntity(coffeeImage);
      final savedImage = await localDataSource.saveCoffeeImage(coffeeImageModel);
      return Either.right(savedImage);
    } catch (e) {
      return Either.left(LocalStorageFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CoffeeImage>>> getSavedCoffeeImages() async {
    try {
      final savedImages = await localDataSource.getSavedCoffeeImages();
      return Either.right(savedImages);
    } catch (e) {
      return Either.left(LocalStorageFailure(message: e.toString()));
    }
  }
}