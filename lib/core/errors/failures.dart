import 'package:equatable/equatable.dart';

abstract class Failures extends Equatable {
  final String message;

  const Failures(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failures {
  const ServerFailure(super.message);
}

class NetworkFailure extends Failures {
  const NetworkFailure(super.message);
}

class DatabaseFailure extends Failures {
  const DatabaseFailure(super.message);
}

class AuthFailure extends Failures {
  const AuthFailure(super.message);
}

class PaymentFailure extends Failures {
  final bool stale;

  const PaymentFailure(super.message, {this.stale = false});

  @override
  List<Object?> get props => [message, stale];
}

class CacheFailure extends Failures {
  const CacheFailure(super.message);
}

class UnexpectedFailure extends Failures {
  const UnexpectedFailure(super.message);
}
