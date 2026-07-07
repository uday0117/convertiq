import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:convertiq/core/utils/logger.dart';

/// Contract for monitoring device network connectivity.
abstract class ConnectivityService {
  Future<bool> get isConnected;

  Stream<bool> get onConnectivityChanged;
}

/// Connectivity Plus-backed implementation.
final class ConnectivityServiceImpl implements ConnectivityService {
  ConnectivityServiceImpl({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;
  static const _tag = 'Connectivity';

  @override
  Future<bool> get isConnected async {
    final results = await _connectivity.checkConnectivity();
    return _hasConnection(results);
  }

  @override
  Stream<bool> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged.map((results) {
      final connected = _hasConnection(results);
      AppLogger.debug(
        'Connectivity changed: ${connected ? 'online' : 'offline'}',
        tag: _tag,
      );
      return connected;
    });
  }

  bool _hasConnection(List<ConnectivityResult> results) {
    return results.any((result) => result != ConnectivityResult.none);
  }
}
