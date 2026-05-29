import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/in_memory_auth_repository.dart';
import '../../domain/entities/user_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/sign_in_demo_user_usecase.dart';
import '../../domain/usecases/sign_out_usecase.dart';
import '../../domain/usecases/watch_session_usecase.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final repository = InMemoryAuthRepository();
  ref.onDispose(repository.dispose);
  return repository;
});

final watchSessionUseCaseProvider = Provider<WatchSessionUseCase>((ref) {
  return WatchSessionUseCase(ref.read(authRepositoryProvider));
});

final signInDemoUserUseCaseProvider = Provider<SignInDemoUserUseCase>((ref) {
  return SignInDemoUserUseCase(ref.read(authRepositoryProvider));
});

final signOutUseCaseProvider = Provider<SignOutUseCase>((ref) {
  return SignOutUseCase(ref.read(authRepositoryProvider));
});

final authSessionProvider = StreamProvider<UserSession?>((ref) {
  return ref.read(watchSessionUseCaseProvider).call();
});
