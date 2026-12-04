import 'dart:async';

import 'package:flutter/widgets.dart';

// Live refresh of the inspection screens (client feedback of December 2026).
// One bus, fed by:
//  - the socket event `inspectionUpdate-<userId>` sent by the servers after
//    every change of an inspection or a dispute (app.dart);
//  - a reservation push received while the app is open (main.dart);
//  - the return to the foreground (null: every screen reloads);
//  - the closing of an inspection / dispute screen (inspection_entry.dart),
//    so that the lists and details behind it show the new status.
// Each screen listens with [InspectionLive.listen] and reloads what it shows.

class InspectionLive {
  InspectionLive._();

  static final StreamController<int?> _bus = StreamController<int?>.broadcast();
  static _Lifecycle? _lifecycle;

  /// [reservationId] null = any reservation may have changed.
  static void notify([int? reservationId]) {
    if (!_bus.isClosed) _bus.add(reservationId);
  }

  /// Reloads on every change of [reservationId] (null: of any reservation),
  /// grouped over a short delay, except while [paused] says a form is being
  /// filled in. Cancel the returned subscription in `onClose` / `dispose`.
  static StreamSubscription<int?> listen({
    int? reservationId,
    required FutureOr<void> Function() reload,
    bool Function()? paused,
    Duration delay = const Duration(milliseconds: 400),
  }) {
    _ensureLifecycle();
    Timer? timer;
    late final StreamSubscription<int?> sub;
    sub = _bus.stream.listen((changed) {
      if (reservationId != null && changed != null && changed != reservationId) return;
      timer?.cancel();
      timer = Timer(delay, () {
        if (paused?.call() == true) return;
        reload();
      });
    }, onDone: () => timer?.cancel());
    return _CancelTimer(sub, () => timer?.cancel());
  }

  static void _ensureLifecycle() {
    if (_lifecycle != null) return;
    try {
      final observer = _Lifecycle();
      WidgetsBinding.instance.addObserver(observer);
      _lifecycle = observer;
    } catch (_) {
      // No binding (unit tests): no foreground refresh.
    }
  }
}

class _Lifecycle with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) InspectionLive.notify();
  }
}

/// Subscription that also stops the pending reload when cancelled.
class _CancelTimer implements StreamSubscription<int?> {
  _CancelTimer(this._inner, this._onCancel);
  final StreamSubscription<int?> _inner;
  final void Function() _onCancel;

  @override
  Future<void> cancel() {
    _onCancel();
    return _inner.cancel();
  }

  @override
  Future<E> asFuture<E>([E? futureValue]) => _inner.asFuture<E>(futureValue);
  @override
  bool get isPaused => _inner.isPaused;
  @override
  void onData(void Function(int? data)? handleData) => _inner.onData(handleData);
  @override
  void onDone(void Function()? handleDone) => _inner.onDone(handleDone);
  @override
  void onError(Function? handleError) => _inner.onError(handleError);
  @override
  void pause([Future<void>? resumeSignal]) => _inner.pause(resumeSignal);
  @override
  void resume() => _inner.resume();
}
