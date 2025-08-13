part of 'coffee_bloc.dart';

abstract class CoffeeEvent extends Equatable {
  const CoffeeEvent();

  @override
  List<Object> get props => [];
}

class LoadRandomCoffeeEvent extends CoffeeEvent {
  const LoadRandomCoffeeEvent();
}

class SaveCoffeeImageEvent extends CoffeeEvent {
  const SaveCoffeeImageEvent({required this.coffeeImage});

  final CoffeeImage coffeeImage;

  @override
  List<Object> get props => [coffeeImage];
}

class LoadSavedCoffeeImagesEvent extends CoffeeEvent {
  const LoadSavedCoffeeImagesEvent();
}