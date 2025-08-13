import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/coffee_image_model.dart';

abstract class CoffeeRemoteDataSource {
  Future<CoffeeImageModel> getRandomCoffee();
}

class CoffeeRemoteDataSourceImpl implements CoffeeRemoteDataSource {
  const CoffeeRemoteDataSourceImpl({required this.client});

  final http.Client client;
  static const String baseUrl = 'https://coffee.alexflipnote.dev';

  @override
  Future<CoffeeImageModel> getRandomCoffee() async {
    final response = await client.get(
      Uri.parse('$baseUrl/random.json'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      return CoffeeImageModel.fromJson(json);
    } else {
      throw Exception('Failed to load coffee image: ${response.statusCode}');
    }
  }
}