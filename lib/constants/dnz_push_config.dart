/// إعدادات DNZ Push — لا ترفع service_account هنا؛ فقط مفتاح API للتسجيل من التطبيق.
class DnzPushConfig {
  static const String apiBase = 'https://dnzteam.online/notifications-api';

  /// مفتاح التسجيل من لوحة DNZ (Create key) — لا ترفع المفتاح الحقيقي إلى Git.
  static const String apiKey = String.fromEnvironment(
    'DNZ_API_KEY',
    defaultValue: 'dnz_live_REPLACE_ME',
  );

  /// recipientId = معرف المستخدم الثابت في التطبيق (Firebase Auth UID / userApp.id).
  static String recipientIdForUser(String userId) {
    final id = userId.trim();
    if (id.isEmpty) return '';
    return id.startsWith('user_') ? id : 'user_$id';
  }

  /// قيم Test send حسب دليل DNZ (يجب تطابق القناة والصوت في التطبيق).
  static const String androidChannelId = 'juhacar_dnz_push_v3';
  static const String androidSound = 'sound';
}
