import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/home_shortcuts_prefs.dart';

Color? _parseCssHex(String? input) {
  if (input == null) return null;
  var s = input.trim();
  if (s.isEmpty) return null;
  if (s.startsWith('#')) s = s.substring(1);
  if (s.length == 6) {
    final v = int.tryParse(s, radix: 16);
    if (v == null) return null;
    return Color(0xFF000000 | v);
  }
  if (s.length == 8) {
    final v = int.tryParse(s, radix: 16);
    if (v == null) return null;
    return Color(v);
  }
  return null;
}

List<Color>? _parseThreeColors(dynamic raw) {
  final strings = <String>[];
  if (raw is List) {
    for (final e in raw) {
      strings.add(e.toString());
    }
  } else if (raw is String) {
    for (final e in raw.split(',')) {
      final t = e.trim();
      if (t.isNotEmpty) strings.add(t);
    }
  }
  if (strings.length < 3) return null;
  final out = <Color>[];
  for (var i = 0; i < 3; i++) {
    final c = _parseCssHex(strings[i]);
    if (c == null) return null;
    out.add(c);
  }
  return out;
}

String _colorToHex6(Color c) {
  final r = c.red.toRadixString(16).padLeft(2, '0');
  final g = c.green.toRadixString(16).padLeft(2, '0');
  final b = c.blue.toRadixString(16).padLeft(2, '0');
  return '#${r.toUpperCase()}${g.toUpperCase()}${b.toUpperCase()}';
}

/// بيانات عرض لكل بطاقة من شاشة التشغيل الأولى (يُدار من الداش → Firestore).
class StartupHubTileRemote {
  final String title;
  final String subtitle;
  final String backgroundImageUrl;

  const StartupHubTileRemote({
    required this.title,
    required this.subtitle,
    required this.backgroundImageUrl,
  });

  bool get hasTitle => title.trim().isNotEmpty;

  bool get hasSubtitle => subtitle.trim().isNotEmpty;

  bool get hasBackground => backgroundImageUrl.trim().isNotEmpty;

  String get resolvedBackgroundUrl =>
      hasBackground ? firebaseUploadPublicUrl(backgroundImageUrl) : '';
}

/// ألوان تدرج بطاقات شاشة المسارات (من `app_config/startup_hub` → `hubCardTheme`).
class StartupHubCardTheme {
  final List<Color> defaultGradient;
  final List<Color> askGradient;
  final Color shadowColor;
  final double shadowAlpha;

  const StartupHubCardTheme._({
    required this.defaultGradient,
    required this.askGradient,
    required this.shadowColor,
    required this.shadowAlpha,
  });

  static const StartupHubCardTheme fallback = StartupHubCardTheme._(
    defaultGradient: [
      Color(0xFFFF6B6B),
      Color(0xFFFF4343),
      Color(0xFF9B1C1C),
    ],
    askGradient: [
      Color(0xFFFF5C5C),
      Color(0xFFFF4343),
      Color(0xFF5C0E0E),
    ],
    shadowColor: Color(0xFF7A1212),
    shadowAlpha: 0.32,
  );

  /// يبني ثيم الألوان من حقول الداش؛ أي لون غير صالح يُستبدل بلون المقابل من الافتراضي.
  factory StartupHubCardTheme.fromUserInputs({
    required List<String> defaultHex3,
    required List<String> askHex3,
    required String shadowHex,
    required double shadowAlpha,
  }) {
    Color pick(List<String> hex, List<Color> fb, int i) {
      if (i < hex.length) {
        final c = _parseCssHex(hex[i]);
        if (c != null) return c;
      }
      return fb[i];
    }

    final fb = StartupHubCardTheme.fallback;
    final def = List<Color>.generate(
      3,
      (i) => pick(defaultHex3, fb.defaultGradient, i),
    );
    final ask = List<Color>.generate(
      3,
      (i) => pick(askHex3, fb.askGradient, i),
    );
    return StartupHubCardTheme._(
      defaultGradient: def,
      askGradient: ask,
      shadowColor: _parseCssHex(shadowHex) ?? fb.shadowColor,
      shadowAlpha: shadowAlpha.clamp(0.0, 1.0),
    );
  }

  factory StartupHubCardTheme.fromFirestore(dynamic raw) {
    if (raw is! Map) return StartupHubCardTheme.fallback;
    final m = Map<String, dynamic>.from(raw);
    final def = _parseThreeColors(m['defaultGradient']) ??
        StartupHubCardTheme.fallback.defaultGradient;
    final ask =
        _parseThreeColors(m['askGradient']) ?? StartupHubCardTheme.fallback.askGradient;
    final shadow = _parseCssHex(m['shadowColor']?.toString()) ??
        StartupHubCardTheme.fallback.shadowColor;
    double alpha = StartupHubCardTheme.fallback.shadowAlpha;
    final a = m['shadowAlpha'];
    if (a is num) {
      alpha = a.toDouble().clamp(0.0, 1.0);
    }
    return StartupHubCardTheme._(
      defaultGradient: def,
      askGradient: ask,
      shadowColor: shadow,
      shadowAlpha: alpha,
    );
  }

  Map<String, dynamic> toFirestoreMap() {
    return {
      'defaultGradient': defaultGradient.map(_colorToHex6).toList(),
      'askGradient': askGradient.map(_colorToHex6).toList(),
      'shadowColor': _colorToHex6(shadowColor),
      'shadowAlpha': shadowAlpha,
    };
  }

  List<String> get defaultGradientHexes =>
      defaultGradient.map(_colorToHex6).toList();

  List<String> get askGradientHexes => askGradient.map(_colorToHex6).toList();

  String get shadowColorHex => _colorToHex6(shadowColor);
}

class StartupHubRemoteBundle {
  final Map<String, StartupHubTileRemote> tiles;
  final StartupHubCardTheme cardTheme;

  const StartupHubRemoteBundle({
    required this.tiles,
    required this.cardTheme,
  });
}

class StartupHubRemoteConfig {
  static const String collection = 'app_config';
  static const String docId = 'startup_hub';

  static Future<StartupHubRemoteBundle> fetch() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection(collection)
          .doc(docId)
          .get();
      if (!snap.exists) {
        return StartupHubRemoteBundle(
          tiles: {},
          cardTheme: StartupHubCardTheme.fallback,
        );
      }
      final data = snap.data();
      if (data == null) {
        return StartupHubRemoteBundle(
          tiles: {},
          cardTheme: StartupHubCardTheme.fallback,
        );
      }
      final out = <String, StartupHubTileRemote>{};
      final tiles = data['tiles'];
      if (tiles is Map) {
        for (final id in HomeShortcutsPrefs.allIds) {
          final raw = _resolveTileById(tiles, id);
          if (raw != null) {
            out[id] = StartupHubTileRemote(
              title: (raw['title'] ?? raw['name'] ?? '').toString(),
              subtitle: (raw['subtitle'] ??
                      raw['description'] ??
                      raw['body'] ??
                      '')
                  .toString(),
              backgroundImageUrl: (raw['backgroundImageUrl'] ??
                      raw['backgroundUrl'] ??
                      raw['imageUrl'] ??
                      '')
                  .toString(),
            );
          }
        }
      }
      final cardTheme = StartupHubCardTheme.fromFirestore(data['hubCardTheme']);
      return StartupHubRemoteBundle(tiles: out, cardTheme: cardTheme);
    } catch (_) {
      return StartupHubRemoteBundle(
        tiles: {},
        cardTheme: StartupHubCardTheme.fallback,
      );
    }
  }

  static Map? _resolveTileById(Map tiles, String id) {
    // قراءة مباشرة بالمعرّف الأساسي
    final direct = tiles[id];
    if (direct is Map) return direct;

    // توافق مع مفاتيح قديمة/بديلة
    final aliases = <String, List<String>>{
      'spare': ['spare_parts', 'spareparts', 'parts'],
      'workshops': ['workshop', 'stores', 'services'],
      'cars': ['car', 'sellingvehicles', 'sellcars'],
      'ask': ['question', 'questions', 'askjuha'],
    };
    for (final key in aliases[id] ?? const <String>[]) {
      final raw = tiles[key];
      if (raw is Map) return raw;
    }
    return null;
  }
}
