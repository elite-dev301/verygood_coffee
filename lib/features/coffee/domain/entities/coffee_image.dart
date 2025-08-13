import 'package:equatable/equatable.dart';

class CoffeeImage extends Equatable {
  const CoffeeImage({
    required this.url,
    this.localPath,
    this.savedAt,
  });

  final String url;
  final String? localPath;
  final DateTime? savedAt;

  bool get isSaved => localPath != null;

  CoffeeImage copyWith({
    String? url,
    String? localPath,
    DateTime? savedAt,
  }) => CoffeeImage(
      url: url ?? this.url,
      localPath: localPath ?? this.localPath,
      savedAt: savedAt ?? this.savedAt,
    );

  @override
  List<Object?> get props => [url, localPath, savedAt];
}