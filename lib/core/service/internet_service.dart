import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

class InternetService {
  InternetService({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity() {
    _watchConnectionChanges().distinct().listen((isConnected) {
      _isOnline = isConnected;
      if (!_controller.isClosed) {
        _controller.add(isConnected);
      }
    });
  }

  final Connectivity _connectivity;
  final StreamController<bool> _controller = StreamController<bool>.broadcast();
  bool? _isOnline;

  Stream<bool> get connectionChanges {
    final current = _isOnline;
    if (current == null) {
      return _controller.stream;
    }

    return Stream<bool>.multi((listener) {
      listener.add(current);
      final subscription = _controller.stream.listen(
        listener.add,
        onError: listener.addError,
        onDone: listener.close,
      );
      listener.onCancel = subscription.cancel;
    });
  }

  Stream<bool> _watchConnectionChanges() async* {
    yield _isConnected(await _connectivity.checkConnectivity());
    yield* _connectivity.onConnectivityChanged.map(_isConnected);
  }

  bool _isConnected(List<ConnectivityResult> results) =>
      !results.contains(ConnectivityResult.none);
}
