import 'package:convertiq/core/utils/logger.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Centralized crash and error reporting via Firebase Crashlytics.
class CrashlyticsService {
  CrashlyticsService(this._crashlytics);

  final FirebaseCrashlytics _crashlytics;
  static const _tag = 'CrashlyticsService';

  Future<void> initialize() async {
    await _crashlytics.setCrashlyticsCollectionEnabled(!kDebugMode);

    FlutterError.onError = (details) {
      _crashlytics.recordFlutterFatalError(details);
      FlutterError.presentError(details);
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      _crashlytics.recordError(error, stack, fatal: true);
      return true;
    };
  }

  Future<void> recordError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  }) async {
    try {
      await _crashlytics.recordError(
        error,
        stackTrace,
        reason: reason,
        fatal: fatal,
      );
    } catch (reportError, reportStack) {
      AppLogger.error(
        'Crashlytics record failed',
        tag: _tag,
        error: reportError,
        stackTrace: reportStack,
      );
    }
  }

  Future<void> log(String message) async {
    try {
      await _crashlytics.log(message);
    } catch (_) {
      // Non-critical.
    }
  }

  Future<void> setCustomKey(String key, Object value) async {
    try {
      await _crashlytics.setCustomKey(key, value);
    } catch (_) {
      // Non-critical.
    }
  }
}
