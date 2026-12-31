import 'package:equatable/equatable.dart';

abstract class Errors extends Equatable {
  final String message;
  const Errors(this.message);
}

class StateError extends Errors {
  const StateError(super.message);

  @override
  List<Object?> get props => [message];
}

class ConnectivityError extends Errors {
  const ConnectivityError(super.message);

  @override
  List<Object?> get props => [];
}
