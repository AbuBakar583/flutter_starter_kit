sealed class AppFailure implements Exception {
  const AppFailure(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => message;
}

final class ConfigurationFailure extends AppFailure {
  const ConfigurationFailure(super.message, [super.cause]);
}

final class NetworkUnavailableFailure extends AppFailure {
  const NetworkUnavailableFailure(super.message, [super.cause]);
}

final class ServerFailure extends AppFailure {
  const ServerFailure(super.message, [super.cause]);
}

final class CacheFailure extends AppFailure {
  const CacheFailure(super.message, [super.cause]);
}

final class UnknownFailure extends AppFailure {
  const UnknownFailure(super.message, [super.cause]);
}
