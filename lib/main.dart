import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/service_locator.dart';
import 'features/coffee/presentation/bloc/coffee_bloc.dart';
import 'features/coffee/presentation/pages/coffee_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(const VeryGoodCoffeeApp());
}

class VeryGoodCoffeeApp extends StatelessWidget {
  const VeryGoodCoffeeApp({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
      create: (context) => getIt<CoffeeBloc>()..add(const LoadRandomCoffeeEvent()),
      child: MaterialApp(
        title: 'Very Good Coffee',
        theme: ThemeData(
          primarySwatch: Colors.brown,
          useMaterial3: true,
        ),
        home: const CoffeePage(),
        debugShowCheckedModeBanner: false,
      ),
    );
}