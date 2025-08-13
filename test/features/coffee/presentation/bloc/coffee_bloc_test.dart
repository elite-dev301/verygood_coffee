import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee_app/core/error/failures.dart';
import 'package:very_good_coffee_app/features/coffee/domain/entities/coffee_image.dart';
import 'package:very_good_coffee_app/features/coffee/domain/repositories/coffee_repository.dart';
import 'package:very_good_coffee_app/features/coffee/domain/usecases/get_random_coffee.dart';
import 'package:very_good_coffee_app/features/coffee/domain/usecases/get_saved_coffee_images.dart';
import 'package:very_good_coffee_app/features/coffee/domain/usecases/save_coffee_image.dart';
import 'package:very_good_coffee_app/features/coffee/presentation/bloc/coffee_bloc.dart';

class MockGetRandomCoffee extends Mock implements GetRandomCoffee {}
class MockSaveCoffeeImage extends Mock implements SaveCoffeeImage {}
class MockGetSavedCoffeeImages extends Mock implements GetSavedCoffeeImages {}

void main() {
  late CoffeeBloc coffeeBloc;
  late MockGetRandomCoffee mockGetRandomCoffee;
  late MockSaveCoffeeImage mockSaveCoffeeImage;
  late MockGetSavedCoffeeImages mockGetSavedCoffeeImages;

  // Register fallback values for custom types
  setUpAll(() {
    registerFallbackValue(const CoffeeImage(
      url: 'https://test.com/fallback.jpg',
    ));
  });

  setUp(() {
    mockGetRandomCoffee = MockGetRandomCoffee();
    mockSaveCoffeeImage = MockSaveCoffeeImage();
    mockGetSavedCoffeeImages = MockGetSavedCoffeeImages();
    
    coffeeBloc = CoffeeBloc(
      getRandomCoffee: mockGetRandomCoffee,
      saveCoffeeImage: mockSaveCoffeeImage,
      getSavedCoffeeImages: mockGetSavedCoffeeImages,
    );
  });

  tearDown(() {
    coffeeBloc.close();
  });

  group('CoffeeBloc', () {
    const testCoffeeImage = CoffeeImage(
      url: 'https://coffee.alexflipnote.dev/abc123.jpg',
    );

    test('initial state is CoffeeInitial', () {
      expect(coffeeBloc.state, equals(const CoffeeInitial()));
    });

    group('LoadRandomCoffeeEvent', () {
      blocTest<CoffeeBloc, CoffeeState>(
        'emits [CoffeeLoading, CoffeeLoaded] when getRandomCoffee succeeds',
        build: () {
          when(() => mockGetRandomCoffee()).thenAnswer(
            (_) async => const Either.right(testCoffeeImage),
          );
          return coffeeBloc;
        },
        act: (bloc) => bloc.add(const LoadRandomCoffeeEvent()),
        expect: () => [
          const CoffeeLoading(),
          const CoffeeLoaded(coffeeImage: testCoffeeImage),
        ],
        verify: (_) {
          verify(() => mockGetRandomCoffee()).called(1);
        },
      );

      blocTest<CoffeeBloc, CoffeeState>(
        'emits [CoffeeLoading, CoffeeError] when getRandomCoffee fails',
        build: () {
          when(() => mockGetRandomCoffee()).thenAnswer(
            (_) async => const Either.left(NetworkFailure(message: 'Network error')),
          );
          return coffeeBloc;
        },
        act: (bloc) => bloc.add(const LoadRandomCoffeeEvent()),
        expect: () => [
          const CoffeeLoading(),
          const CoffeeError(message: 'Network error'),
        ],
        verify: (_) {
          verify(() => mockGetRandomCoffee()).called(1);
        },
      );
    });

    group('SaveCoffeeImageEvent', () {
      const savedCoffeeImage = CoffeeImage(
        url: 'https://coffee.alexflipnote.dev/abc123.jpg',
        localPath: '/path/to/saved/image.jpg',
        savedAt: null,
      );

      blocTest<CoffeeBloc, CoffeeState>(
        'emits [CoffeeSaving, CoffeeSaved] when saveCoffeeImage succeeds',
        build: () {
          when(() => mockSaveCoffeeImage(testCoffeeImage)).thenAnswer(
            (_) async => const Either.right(savedCoffeeImage),
          );
          return coffeeBloc;
        },
        seed: () => const CoffeeLoaded(coffeeImage: testCoffeeImage),
        act: (bloc) => bloc.add(const SaveCoffeeImageEvent(coffeeImage: testCoffeeImage)),
        expect: () => [
          const CoffeeSaving(coffeeImage: testCoffeeImage),
          const CoffeeSaved(coffeeImage: savedCoffeeImage),
        ],
        verify: (_) {
          verify(() => mockSaveCoffeeImage(testCoffeeImage)).called(1);
        },
      );

      blocTest<CoffeeBloc, CoffeeState>(
        'emits [CoffeeSaving, CoffeeError] when saveCoffeeImage fails',
        build: () {
          when(() => mockSaveCoffeeImage(testCoffeeImage)).thenAnswer(
            (_) async => const Either.left(LocalStorageFailure(message: 'Storage error')),
          );
          return coffeeBloc;
        },
        seed: () => const CoffeeLoaded(coffeeImage: testCoffeeImage),
        act: (bloc) => bloc.add(const SaveCoffeeImageEvent(coffeeImage: testCoffeeImage)),
        expect: () => [
          const CoffeeSaving(coffeeImage: testCoffeeImage),
          const CoffeeError(message: 'Storage error'),
        ],
        verify: (_) {
          verify(() => mockSaveCoffeeImage(testCoffeeImage)).called(1);
        },
      );
    });

    group('LoadSavedCoffeeImagesEvent', () {
      const savedImages = [
        CoffeeImage(
          url: 'https://coffee.alexflipnote.dev/abc123.jpg',
          localPath: '/path/to/saved/image1.jpg',
        ),
        CoffeeImage(
          url: 'https://coffee.alexflipnote.dev/def456.jpg',
          localPath: '/path/to/saved/image2.jpg',
        ),
      ];

      blocTest<CoffeeBloc, CoffeeState>(
        'emits [SavedCoffeeImagesLoading, SavedCoffeeImagesLoaded] when getSavedCoffeeImages succeeds',
        build: () {
          when(() => mockGetSavedCoffeeImages()).thenAnswer(
            (_) async => const Either.right(savedImages),
          );
          return coffeeBloc;
        },
        act: (bloc) => bloc.add(const LoadSavedCoffeeImagesEvent()),
        expect: () => [
          const SavedCoffeeImagesLoading(),
          const SavedCoffeeImagesLoaded(savedImages: savedImages),
        ],
        verify: (_) {
          verify(() => mockGetSavedCoffeeImages()).called(1);
        },
      );

      blocTest<CoffeeBloc, CoffeeState>(
        'emits [SavedCoffeeImagesLoading, CoffeeError] when getSavedCoffeeImages fails',
        build: () {
          when(() => mockGetSavedCoffeeImages()).thenAnswer(
            (_) async => const Either.left(LocalStorageFailure(message: 'Storage error')),
          );
          return coffeeBloc;
        },
        act: (bloc) => bloc.add(const LoadSavedCoffeeImagesEvent()),
        expect: () => [
          const SavedCoffeeImagesLoading(),
          const CoffeeError(message: 'Storage error'),
        ],
        verify: (_) {
          verify(() => mockGetSavedCoffeeImages()).called(1);
        },
      );
    });
  });
}