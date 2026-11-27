import 'package:hive_flutter/hive_flutter.dart';

class RecentSearchService {
  RecentSearchService({required Box box}) : _box = box;

  static const String _key = 'recent_searches';
  static const int _maxItems = 8;

  final Box _box;

  List<String> getRecentSearches() {
    final value = _box.get(_key);
    if (value is! List) return <String>[];

    return value.whereType<String>().toList();
  }

  Future<void> addSearch(String city) async {
    final name = city.trim();
    if (name.isEmpty) return;

    final recent = getRecentSearches()
      ..removeWhere((item) => item.toLowerCase() == name.toLowerCase());
    recent.insert(0, name);

    if (recent.length > _maxItems) {
      recent.removeRange(_maxItems, recent.length);
    }

    await _box.put(_key, recent);
  }

  Future<void> removeSearch(String city) async {
    final recent = getRecentSearches()
      ..removeWhere((item) => item.toLowerCase() == city.trim().toLowerCase());

    await _box.put(_key, recent);
  }
}
