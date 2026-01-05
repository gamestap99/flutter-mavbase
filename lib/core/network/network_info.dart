import 'package:connectivity_plus/connectivity_plus.dart';

/// Abstract network info interface
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

/// Network info implementation using connectivity_plus
class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;

  NetworkInfoImpl({required this.connectivity});

  @override
  Future<bool> get isConnected async {
    final result = await connectivity.checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }
}
