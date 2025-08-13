import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure({required this.message});
  
  final String message;

  @override
  List<Object> get props => [message];
}

class NetworkFailure extends Failure {
  const NetworkFailure({required super.message});
}

class LocalStorageFailure extends Failure {
  const LocalStorageFailure({required super.message});
}

class UnknownFailure extends Failure {
  const UnknownFailure({required super.message});
}