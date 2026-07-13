import 'package:shared_preferences/shared_preferences.dart';

/// اختصارات الرئيسية القابلة للإخفاء من داخل التطبيق.
class HomeShortcutsPrefs {
  static const _key = 'juhacar_home_shortcuts_v1';

  /// معرفات ثابتة: قطع غيار، ورش، بيع/شراء، اسأل.
  static const List<String> allIds = [
    'spare',
    'workshops',
    'cars',
    'ask',
  ];

  static Future<List<String>> loadEnabledIds() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_key);
    if (raw == null || raw.trim().isEmpty) {
      return List<String>.from(allIds);
    }
    final parts = raw.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    final valid = parts.where(allIds.contains).toList();
    if (valid.isEmpty) return List<String>.from(allIds);
    return valid;
  }

  static Future<void> saveEnabledIds(List<String> ids) async {
    final p = await SharedPreferences.getInstance();
    final cleaned = ids.where(allIds.contains).toList();
    await p.setString(_key, cleaned.join(','));
  }
}
