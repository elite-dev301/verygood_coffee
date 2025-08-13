import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/coffee_bloc.dart';
import '../widgets/action_buttons.dart';
import '../widgets/coffee_image_widget.dart';
import 'saved_coffee_page.dart';

class CoffeePage extends StatelessWidget {
  const CoffeePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
        title: const Text('Very Good Coffee'),
        backgroundColor: Colors.brown[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SavedCoffeePage(),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocListener<CoffeeBloc, CoffeeState>(
        listener: (context, state) {
          if (state is CoffeeSaved) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Coffee image saved successfully!'),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is CoffeeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.message}'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: BlocBuilder<CoffeeBloc, CoffeeState>(
          builder: (context, state) => Column(
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8.0,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: _buildCoffeeImageWidget(context, state),
                    ),
                  ),
                ),
                ActionButtons(state: state),
                const SizedBox(height: 32),
              ],
            ),
        ),
      ),
    );

  Widget _buildCoffeeImageWidget(BuildContext context, CoffeeState state) {
    if (state is CoffeeLoading) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.brown),
        ),
      );
    } else if (state is CoffeeLoaded || 
               state is CoffeeSaving || 
               state is CoffeeSaved) {
      final coffeeImage = state is CoffeeLoaded 
          ? state.coffeeImage
          : state is CoffeeSaving 
              ? state.coffeeImage
              : (state as CoffeeSaved).coffeeImage;
      
      return CoffeeImageWidget(
        coffeeImage: coffeeImage,
        isLoading: state is CoffeeSaving,
      );
    } else if (state is CoffeeError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              state.message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }
}