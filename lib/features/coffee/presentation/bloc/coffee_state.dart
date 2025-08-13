part of 'coffee_bloc.dart';

abstract class CoffeeState extends Equatable {
  const CoffeeState();

  @override
  List<Object> get props => [];
}

class CoffeeInitial extends CoffeeState {
  const CoffeeInitial();
}

class CoffeeLoading extends CoffeeState {
  const CoffeeLoading();
}

class CoffeeLoaded extends CoffeeState {
  const CoffeeLoaded({required this.coffeeImage});

  final CoffeeImage coffeeImage;

  @override
  List<Object> get props => [coffeeImage];
}

class CoffeeSaving extends CoffeeState {
  const CoffeeSaving({required this.coffeeImage});

  final CoffeeImage coffeeImage;

  @override
  List<Object> get props => [coffeeImage];
}

class CoffeeSaved extends CoffeeState {
  const CoffeeSaved({required this.coffeeImage});

  final CoffeeImage coffeeImage;

  @override
  List<Object> get props => [coffeeImage];
}

class SavedCoffeeImagesLoading extends CoffeeState {
  const SavedCoffeeImagesLoading();
}

class SavedCoffeeImagesLoaded extends CoffeeState {
  const SavedCoffeeImagesLoaded({required this.savedImages});

  final List<CoffeeImage> savedImages;

  @override
  List<Object> get props => [savedImages];
}

class CoffeeError extends CoffeeState {
  const CoffeeError({required this.message});

  final String message;

  @override
  List<Object> get props => [message];
}