import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/coffee_image.dart';
import '../../domain/usecases/get_random_coffee.dart';
import '../../domain/usecases/get_saved_coffee_images.dart';
import '../../domain/usecases/save_coffee_image.dart';

part 'coffee_event.dart';
part 'coffee_state.dart';

class CoffeeBloc extends Bloc<CoffeeEvent, CoffeeState> {
  CoffeeBloc({
    required this.getRandomCoffee,
    required this.saveCoffeeImage,
    required this.getSavedCoffeeImages,
  }) : super(const CoffeeInitial()) {
    on<LoadRandomCoffeeEvent>(_onLoadRandomCoffee);
    on<SaveCoffeeImageEvent>(_onSaveCoffeeImage);
    on<LoadSavedCoffeeImagesEvent>(_onLoadSavedCoffeeImages);
  }

  final GetRandomCoffee getRandomCoffee;
  final SaveCoffeeImage saveCoffeeImage;
  final GetSavedCoffeeImages getSavedCoffeeImages;

  Future<void> _onLoadRandomCoffee(
    LoadRandomCoffeeEvent event,
    Emitter<CoffeeState> emit,
  ) async {
    emit(const CoffeeLoading());
    
    final result = await getRandomCoffee();
    
    result.fold(
      (failure) => emit(CoffeeError(message: failure.message)),
      (coffeeImage) => emit(CoffeeLoaded(coffeeImage: coffeeImage)),
    );
  }

  Future<void> _onSaveCoffeeImage(
    SaveCoffeeImageEvent event,
    Emitter<CoffeeState> emit,
  ) async {
    final currentState = state;
    if (currentState is CoffeeLoaded) {
      emit(CoffeeSaving(coffeeImage: currentState.coffeeImage));
      
      final result = await saveCoffeeImage(event.coffeeImage);
      
      result.fold(
        (failure) => emit(CoffeeError(message: failure.message)),
        (savedImage) => emit(CoffeeSaved(coffeeImage: savedImage)),
      );
    }
  }

  Future<void> _onLoadSavedCoffeeImages(
    LoadSavedCoffeeImagesEvent event,
    Emitter<CoffeeState> emit,
  ) async {
    emit(const SavedCoffeeImagesLoading());
    
    final result = await getSavedCoffeeImages();
    
    result.fold(
      (failure) => emit(CoffeeError(message: failure.message)),
      (savedImages) => emit(SavedCoffeeImagesLoaded(savedImages: savedImages)),
    );
  }
}