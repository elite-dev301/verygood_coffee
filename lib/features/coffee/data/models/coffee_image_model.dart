import '../../domain/entities/coffee_image.dart';

class CoffeeImageModel extends CoffeeImage {
  const CoffeeImageModel({
    required super.url,
    super.localPath,
    super.savedAt,
  });

  factory CoffeeImageModel.fromLocal(Map<String, dynamic> json) => CoffeeImageModel(
      url: json['url'] as String,
      localPath: json['localPath'] as String?,
      savedAt: json['savedAt'] != null 
          ? DateTime.parse(json['savedAt'] as String)
          : null,
    );

  factory CoffeeImageModel.fromJson(Map<String, dynamic> json) => CoffeeImageModel(
      url: json['file'] as String,
    );

  factory CoffeeImageModel.fromEntity(CoffeeImage entity) => CoffeeImageModel(
      url: entity.url,
      localPath: entity.localPath,
      savedAt: entity.savedAt,
    );

  Map<String, dynamic> toJson() => {
      'url': url,
      'localPath': localPath,
      'savedAt': savedAt?.toIso8601String(),
    };
}