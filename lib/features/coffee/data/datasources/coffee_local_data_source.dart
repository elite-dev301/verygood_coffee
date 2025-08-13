import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import '../models/coffee_image_model.dart';

abstract class CoffeeLocalDataSource {
  Future<CoffeeImageModel> saveCoffeeImage(CoffeeImageModel coffeeImage);
  Future<List<CoffeeImageModel>> getSavedCoffeeImages();
}

class CoffeeLocalDataSourceImpl implements CoffeeLocalDataSource {
  static const String _imagesDirectory = 'coffee_images';
  static const String _metadataFile = 'saved_images.json';

  @override
  Future<CoffeeImageModel> saveCoffeeImage(CoffeeImageModel coffeeImage) async {
    try {
      // Download the image
      final response = await http.get(Uri.parse(coffeeImage.url));
      if (response.statusCode != 200) {
        throw Exception('Failed to download image');
      }

      // Get app directory
      final appDir = await getApplicationDocumentsDirectory();
      final imagesDir = Directory('${appDir.path}/$_imagesDirectory');
      
      if (!await imagesDir.exists()) {
        await imagesDir.create(recursive: true);
      }

      // Save image file
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final imagePath = '${imagesDir.path}/$fileName';
      final imageFile = File(imagePath);
      await imageFile.writeAsBytes(response.bodyBytes);

      // Create updated model
      final savedImage = CoffeeImageModel(
        url: coffeeImage.url,
        localPath: imagePath,
        savedAt: DateTime.now(),
      );

      // Update metadata
      await _updateMetadata(savedImage);

      return savedImage;
    } catch (e) {
      throw Exception('Failed to save image: $e');
    }
  }

  @override
  Future<List<CoffeeImageModel>> getSavedCoffeeImages() async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final metadataFile = File('${appDir.path}/$_metadataFile');

      if (!await metadataFile.exists()) {
        return [];
      }

      final jsonString = await metadataFile.readAsString();
      final List<dynamic> jsonList = jsonDecode(jsonString);
      
      return jsonList
          .map((json) => CoffeeImageModel.fromLocal(json))
          .where((image) => File(image.localPath!).existsSync())
          .toList()
        ..sort((a, b) => b.savedAt!.compareTo(a.savedAt!));
    } catch (e) {
      throw Exception('Failed to load saved images: $e');
    }
  }

  Future<void> _updateMetadata(CoffeeImageModel savedImage) async {
    final appDir = await getApplicationDocumentsDirectory();
    final metadataFile = File('${appDir.path}/$_metadataFile');

    var savedImages = <Map<String, dynamic>>[];
    
    if (await metadataFile.exists()) {
      final jsonString = await metadataFile.readAsString();
      final List<dynamic> jsonList = jsonDecode(jsonString);
      savedImages = jsonList.cast<Map<String, dynamic>>();
    }

    savedImages.add(savedImage.toJson());
    
    await metadataFile.writeAsString(
      jsonEncode(savedImages),
    );
  }
}