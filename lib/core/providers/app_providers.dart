import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../network/dio_provider.dart';
import '../network/network_info.dart';

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.fromEnvironment(dotenv.env);
});

final connectivityProvider = Provider<Connectivity>((ref) {
  return Connectivity();
});

final networkInfoProvider = Provider<NetworkInfo>((ref) {
  return ConnectivityNetworkInfo(ref.read(connectivityProvider));
});

final dioProvider = Provider<Dio>((ref) {
  final dio = createDio(ref.read(appConfigProvider));
  ref.onDispose(() => dio.close(force: true));
  return dio;
});
