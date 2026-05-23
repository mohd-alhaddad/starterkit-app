import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_provider.g.dart';

enum ConnectivityStatusEnum { online, offline }

/// True online/offline signal for the kit. Watches `connectivity_plus`'s
/// hardware events AND verifies actual internet reachability by hitting a
/// DNS lookup — Wi-Fi can be connected to a captive portal that drops every
/// request, and `Connectivity` alone would report online.
///
/// Mount with `ref.watch(connectivityStatusProvider)` from a banner widget;
/// the kit's `ConnectivityBanner` (in widgets.dart) does this.
@Riverpod(keepAlive: true)
class ConnectivityStatus extends _$ConnectivityStatus {
  StreamSubscription<List<ConnectivityResult>>? _sub;

  @override
  ConnectivityStatusEnum build() {
    _listen();
    ref.onDispose(() => _sub?.cancel());
    // Optimistic — verify on the first tick of the stream.
    return ConnectivityStatusEnum.online;
  }

  void _listen() {
    final connectivity = Connectivity();

    // Kick off an initial reachability check so we don't sit on the wrong
    // state until the next hardware event (which may never come on a
    // stable network).
    () async {
      final initial = await connectivity.checkConnectivity();
      final online = await _hasInternet(initial);
      state = online
          ? ConnectivityStatusEnum.online
          : ConnectivityStatusEnum.offline;
    }();

    _sub = connectivity.onConnectivityChanged.listen((result) async {
      final online = await _hasInternet(result);
      state = online
          ? ConnectivityStatusEnum.online
          : ConnectivityStatusEnum.offline;
    });
  }

  /// Hardware says we're connected — verify by hitting a DNS lookup.
  /// Returns true only when packets can actually leave the device.
  Future<bool> _hasInternet(List<ConnectivityResult> result) async {
    if (result.contains(ConnectivityResult.none)) return false;
    try {
      final lookup = await InternetAddress.lookup('one.one.one.one')
          .timeout(const Duration(seconds: 3));
      return lookup.isNotEmpty && lookup.first.rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
