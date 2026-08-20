import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityProvider = StreamProvider<bool>((ref) async* {
  final service = Connectivity();
  Future<bool> readStatus() async {
    final result = await service.checkConnectivity();
    return result.any((item) => item != ConnectivityResult.none);
  }

  yield await readStatus();
  await for (final result in service.onConnectivityChanged) {
    yield result.any((item) => item != ConnectivityResult.none);
  }
});

class SearchDebouncer {
  Timer? _timer;

  void run(Duration delay, void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() => _timer?.cancel();
}
