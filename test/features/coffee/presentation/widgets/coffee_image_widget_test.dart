import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:very_good_coffee_app/features/coffee/domain/entities/coffee_image.dart';
import 'package:very_good_coffee_app/features/coffee/presentation/widgets/coffee_image_widget.dart';

void main() {
  group('CoffeeImageWidget', () {
    const testCoffeeImage = CoffeeImage(
      url: 'https://coffee.alexflipnote.dev/abc123.jpg',
    );

    testWidgets('should display cached network image', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CoffeeImageWidget(coffeeImage: testCoffeeImage),
          ),
        ),
      );

      expect(find.byType(CachedNetworkImage), findsOneWidget);
    });

    testWidgets('should show loading overlay when isLoading is true', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CoffeeImageWidget(
              coffeeImage: testCoffeeImage,
              isLoading: true,
            ),
          ),
        ),
      );

      expect(find.text('Saving image...'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNWidgets(2));
    });

    testWidgets('should not show loading overlay when isLoading is false', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CoffeeImageWidget(
              coffeeImage: testCoffeeImage,
              isLoading: false,
            ),
          ),
        ),
      );

      expect(find.text('Saving image...'), findsNothing);
    });
  });
}