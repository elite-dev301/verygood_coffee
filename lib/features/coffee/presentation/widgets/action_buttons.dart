import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/coffee_bloc.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({
    required this.state, super.key,
  });

  final CoffeeState state;

  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _isButtonsEnabled ? () {
                context.read<CoffeeBloc>().add(const LoadRandomCoffeeEvent());
              } : null,
              icon: const Icon(Icons.refresh),
              label: const Text('New Coffee'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[600],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _isButtonsEnabled && _canSave ? () {
                final coffeeImage = _getCurrentCoffeeImage();
                if (coffeeImage != null) {
                  context.read<CoffeeBloc>().add(
                    SaveCoffeeImageEvent(coffeeImage: coffeeImage),
                  );
                }
              } : null,
              icon: const Icon(Icons.favorite),
              label: const Text('Save'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[600],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );

  bool get _isButtonsEnabled => state is! CoffeeLoading && state is! CoffeeSaving;

  bool get _canSave => state is CoffeeLoaded || state is CoffeeSaved;

  dynamic _getCurrentCoffeeImage() {
    if (state is CoffeeLoaded) {
      return (state as CoffeeLoaded).coffeeImage;
    } else if (state is CoffeeSaved) {
      return (state as CoffeeSaved).coffeeImage;
    }
    return null;
  }
}