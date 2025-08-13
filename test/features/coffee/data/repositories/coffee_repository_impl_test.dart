import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee_app/core/error/failures.dart';
import 'package:very_good_coffee_app/features/coffee/data/datasources/coffee_local_data_source.dart';
import 'package:very_good_coffee_app/features/coffee/data/datasources/coffee_remote_data_source.dart';
import 'package:very_good_coffee_app/features/coffee/data/models/coffee_image_model.dart';
import 'package:very_good_coffee_app/features/coffee/data/repositories/coffee_repository_impl.dart';
import 'package:very_good_coffee_app/features/coffee/domain/entities/coffee_image.dart';

class MockCoffeeRemoteDataSource extends Mock implements CoffeeRemoteDataSource {}
class MockCoffeeLocalDataSource extends Mock implements CoffeeLocalDataSource {}

void main() {
  late CoffeeRepositoryImpl repository;
  late MockCoffeeRemoteDataSource mockRemoteDataSource;
  late MockCoffeeLocalDataSource mockLocalDataSource;

  // Register fallback values for custom types
  setUpAll(() {
    registerFallbackValue(const CoffeeImageModel(
      url: 'https://test.com/fallback.jpg',
    ));
  });

  setUp(() {
    mockRemoteDataSource = MockCoffeeRemoteDataSource();
    mockLocalDataSource = MockCoffeeLocalDataSource();
    repository = CoffeeRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
    );
  });

  group('getRandomCoffee', () {
    const testCoffeeImageModel = CoffeeImageModel(
      url: 'https://coffee.alexflipnote.dev/abc123.jpg',
    );

    test('should return CoffeeImage when remote data source succeeds', () async {
      // arrange
      when(() => mockRemoteDataSource.getRandomCoffee())
          .thenAnswer((_) async => testCoffeeImageModel);

      // act
      final result = await repository.getRandomCoffee();

      // assert
      expect(result.isRight, true);
      expect(result.right, equals(testCoffeeImageModel));
      verify(() => mockRemoteDataSource.getRandomCoffee()).called(1);
    });

    test('should return NetworkFailure when remote data source throws exception', () async {
      // arrange
      when(() => mockRemoteDataSource.getRandomCoffee())
          .thenThrow(Exception('Network error'));

      // act
      final result = await repository.getRandomCoffee();

      // assert
      expect(result.isLeft, true);
      expect(result.left, isA<NetworkFailure>());
      verify(() => mockRemoteDataSource.getRandomCoffee()).called(1);
    });
  });

  group('saveCoffeeImage', () {
    const testCoffeeImage = CoffeeImage(
      url: 'https://coffee.alexflipnote.dev/abc123.jpg',
    );

    const savedCoffeeImageModel = CoffeeImageModel(
      url: 'https://coffee.alexflipnote.dev/abc123.jpg',
      localPath: '/path/to/saved/image.jpg',
      savedAt: null,
    );

    test('should return saved CoffeeImage when local data source succeeds', () async {
      // arrange
      when(() => mockLocalDataSource.saveCoffeeImage(any()))
          .thenAnswer((_) async => savedCoffeeImageModel);

      // act
      final result = await repository.saveCoffeeImage(testCoffeeImage);

      // assert
      expect(result.isRight, true);
      expect(result.right, equals(savedCoffeeImageModel));
      verify(() => mockLocalDataSource.saveCoffeeImage(any())).called(1);
    });

    test('should return LocalStorageFailure when local data source throws exception', () async {
      // arrange
      when(() => mockLocalDataSource.saveCoffeeImage(any()))
          .thenThrow(Exception('Storage error'));

      // act
      final result = await repository.saveCoffeeImage(testCoffeeImage);

      // assert
      expect(result.isLeft, true);
      expect(result.left, isA<LocalStorageFailure>());
      verify(() => mockLocalDataSource.saveCoffeeImage(any())).called(1);
    });
  });

  group('getSavedCoffeeImages', () {
    const savedImages = [
      CoffeeImageModel(
        url: 'https://coffee.alexflipnote.dev/abc123.jpg',
        localPath: '/path/to/saved/image1.jpg',
      ),
      CoffeeImageModel(
        url: 'https://coffee.alexflipnote.dev/def456.jpg',
        localPath: '/path/to/saved/image2.jpg',
      ),
    ];

    test('should return list of saved CoffeeImages when local data source succeeds', () async {
      // arrange
      when(() => mockLocalDataSource.getSavedCoffeeImages())
          .thenAnswer((_) async => savedImages);

      // act
      final result = await repository.getSavedCoffeeImages();

      // assert
      expect(result.isRight, true);
      expect(result.right, equals(savedImages));
      verify(() => mockLocalDataSource.getSavedCoffeeImages()).called(1);
    });

    test('should return LocalStorageFailure when local data source throws exception', () async {
      // arrange
      when(() => mockLocalDataSource.getSavedCoffeeImages())
          .thenThrow(Exception('Storage error'));

      // act
      final result = await repository.getSavedCoffeeImages();

      // assert
      expect(result.isLeft, true);
      expect(result.left, isA<LocalStorageFailure>());
      verify(() => mockLocalDataSource.getSavedCoffeeImages()).called(1);
    });
  });
}