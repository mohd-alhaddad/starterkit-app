// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:starterkit/src/core/network/connectivity/connectivity_service.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
//
// part 'connectivity_provider.g.dart';
//
// enum ConnectivityStatus { isConnected, isDisconnected }
//
// @riverpod
// ConnectivityService connectivityService(Ref ref) {
//   return ConnectivityService();
// }
//
// @riverpod
// Stream<ConnectivityStatus> connectivityStatus(Ref ref) async* {
//   final service = ref.watch(connectivityServiceProvider);
//
//   // Yield the initial status
//   final initialResults = await service.checkConnectivity();
//   yield service.isConnected(initialResults)
//       ? ConnectivityStatus.isConnected
//       : ConnectivityStatus.isDisconnected;
//
//   // Yield subsequent status changes
//   await for (final results in service.onConnectivityChanged) {
//     yield service.isConnected(results)
//         ? ConnectivityStatus.isConnected
//         : ConnectivityStatus.isDisconnected;
//   }
// }

/*
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_provider.g.dart';

enum ConnectivityStatus { isConnected, isDisconnected }

@Riverpod(keepAlive: true)
Stream<ConnectivityStatus> connectivityStatus(Ref ref) async* {
  // Yield the initial state
  final connectivity = Connectivity();

  // Listen to the stream of connectivity changes
  await for (final result in connectivity.onConnectivityChanged) {
    if (result.contains(ConnectivityResult.none)) {
      yield ConnectivityStatus.isDisconnected;
    } else {
      yield ConnectivityStatus.isConnected;
    }
  }
}

 */

/*
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_provider.g.dart';

@Riverpod(keepAlive: true)
Stream<bool> internetStatus(Ref ref) async* {
  final connectivity = Connectivity();

  // Helper function to check real internet access
  Future<bool> hasActualInternet(List<ConnectivityResult> results) async {
    if (results.isEmpty || results.contains(ConnectivityResult.none)) return false;
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  // 1. Check initial status
  final initial = await connectivity.checkConnectivity();
  yield await hasActualInternet(initial);

  // 2. Listen for hardware changes and verify internet
  await for (final results in connectivity.onConnectivityChanged) {
    yield await hasActualInternet(results);
  }
}

 */

import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_provider.g.dart';

enum ConnectivityStatusEnum { online, offline }

@Riverpod(keepAlive: true)
class ConnectivityStatus extends _$ConnectivityStatus {
  StreamSubscription<dynamic>? _sub;

  @override
  ConnectivityStatusEnum build() {
    _listen();
    ref.onDispose(() => _sub?.cancel());
    return ConnectivityStatusEnum.online;
  }

  void _listen() {
    final connectivity = Connectivity();

    _sub = connectivity.onConnectivityChanged.listen((result) async {
      final hasInternet = await _hasInternet(result);
      if(hasInternet){
        state = ConnectivityStatusEnum.online;
      }
    });
  }

  Future<bool> _hasInternet(List<ConnectivityResult> result) async {
    if (result.contains(ConnectivityResult.none)) return false;
    try {
      final lookup = await InternetAddress.lookup('google.com');
      return lookup.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
