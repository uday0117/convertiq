import 'package:convertiq/core/utils/logger.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// Contract for local Hive database operations.
abstract class HiveService {
  Future<void> init();

  Future<Box> openBox(String name);

  Future<void> put(String boxName, String key, dynamic value);

  dynamic get(String boxName, String key, {dynamic defaultValue});

  Future<void> delete(String boxName, String key);

  Future<void> clearBox(String boxName);

  Future<void> close();
}

/// Hive-backed implementation for persistent local storage.
final class HiveServiceImpl implements HiveService {
  static const _tag = 'HiveService';

  @override
  Future<void> init() async {
    await Hive.initFlutter();
    AppLogger.info('Hive initialized', tag: _tag);
  }

  @override
  Future<Box> openBox(String name) async {
    if (Hive.isBoxOpen(name)) {
      return Hive.box(name);
    }

    final box = await Hive.openBox(name);
    AppLogger.debug('Opened box: $name', tag: _tag);
    return box;
  }

  @override
  Future<void> put(String boxName, String key, dynamic value) async {
    final box = await openBox(boxName);
    await box.put(key, value);
  }

  @override
  dynamic get(String boxName, String key, {dynamic defaultValue}) {
    if (!Hive.isBoxOpen(boxName)) {
      return defaultValue;
    }

    return Hive.box(boxName).get(key, defaultValue: defaultValue);
  }

  @override
  Future<void> delete(String boxName, String key) async {
    final box = await openBox(boxName);
    await box.delete(key);
  }

  @override
  Future<void> clearBox(String boxName) async {
    final box = await openBox(boxName);
    await box.clear();
  }

  @override
  Future<void> close() async {
    await Hive.close();
    AppLogger.info('Hive closed', tag: _tag);
  }
}
