import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/storage_constants.dart';
import '../../injection_container.dart'; // Ensure sl is initialized before this is used

/// يدير لغة التطبيق المحفوظة والافتراضية حتى تبدأ الواجهة بالاتجاه والنص المناسبين.
/// Resolves and persists the app locale so the first frame reflects the saved preference or English.
class LocaleManager {
  /// يمنع إنشاء مدير اللغة لأن جميع عملياته ثابتة ومشتركة.
  /// Prevents instantiation because all locale operations are static and
  /// shared.
  LocaleManager._();

  /// اللغات التي يستطيع التطبيق عرضها فعليًا داخل `MaterialApp`.
  /// Locales that the app can genuinely render through `MaterialApp`.
  static const List<Locale> supportedLocales = [
    Locale('en', ''), // English
    Locale('ar', ''), // Arabic
  ];

  /// رموز اللغات المختصرة المستخدمة للتحقق من التفضيل المحفوظ أو لغة النظام.
  /// Short language codes used to validate saved preferences and the platform locale.
  static const List<String> supportedLocalesShort = ['en', 'ar'];

  /// اللغة الاحتياطية التي تُستخدم عندما لا توجد تفضيلات صالحة أو مدعومة.
  /// Fallback locale used when no valid or supported locale is available.
  static const Locale defaultLocale = Locale('en', '');

  /// يفضّل اللغة المحفوظة، ثم الإنجليزية عند غيابه.
  /// Prefers the saved language, then English.
  static Future<Locale> getInitialLocale() async => getCurrentLocale();

  /// يحفظ رمز اللغة فقط لأن هذا المستوى لا يميّز بين النسخ الإقليمية.
  /// Stores only the language code because this layer does not distinguish regional variants.
  static Future<void> setLocale(Locale locale) async {
    final prefs = sl<SharedPreferences>();
    await prefs.setString('preferred_language', locale.languageCode);
    await prefs.setString(StorageConstants.language, locale.languageCode);
  }

  /// يعيد اللغة النشطة من شجرة الواجهات، أو اللغة الاحتياطية إذا لم تتوفر.
  /// Returns the active locale from the widget tree, or the fallback when unavailable.
  static Locale getCurrentLocale([BuildContext? context]) {
    if (context != null) {
      return Localizations.localeOf(context);
    }
    if (!sl.isRegistered<SharedPreferences>()) return defaultLocale;
    final prefs = sl<SharedPreferences>();
    final savedLocale = ['preferred_language', StorageConstants.language, 'app_language']
        .map(prefs.getString)
        .whereType<String>()
        .firstWhere(supportedLocalesShort.contains, orElse: () => 'en');

    return Locale(savedLocale);
  }
}
