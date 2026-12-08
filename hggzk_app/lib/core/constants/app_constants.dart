/// القيم الثابتة التي تضبط سلوك الواجهة والتنسيق والحدود التشغيلية للتطبيق.
/// Shared constants that control UI behavior, formatting, and runtime limits.
class AppConstants {
  /// يمنع إنشاء مثيل لأن القيم هنا ثابتة على مستوى المشروع.
  /// Prevents instantiation because all values are project-wide constants.
  AppConstants._();

  /// معلومات التعريف الأساسية للتطبيق.
  /// Basic app identity values.
  static const String appName = 'hggzk';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  /// مدد تشغيلية موحدة حتى تتطابق تجربة الاستخدام بين الشاشات.
  /// Standard durations used to keep interactions consistent across screens.
  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration debounceTime = Duration(milliseconds: 500);
  static const Duration snackBarDuration = Duration(seconds: 3);

  /// حدود تمنع تجاوز الحجم أو العدد المسموح به داخل التدفقات الأساسية.
  /// Limits that cap upload sizes and validation thresholds.
  static const int maxImageUploadSize = 10 * 1024 * 1024; // 10MB
  static const int maxImagesPerProperty = 20;
  static const int maxReviewImages = 5;
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 50;
  static const int otpLength = 6;

  /// صيغ العرض القياسية للتواريخ والأرقام داخل الواجهة.
  /// Shared display formats for dates, times, and currencies.
  static const String dateFormat = 'dd/MM/yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  static const String currencyCode = 'YER';
  static const String currencySymbol = '﷼';

  /// نقطة البداية الافتراضية للخريطة عندما لا يملك العقار إحداثياته.
  /// Default map coordinates used when a property lacks its own location.
  static const double defaultLatitude = 15.3694;
  static const double defaultLongitude = 44.1910;
  static const double defaultZoom = 12.0;

  /// أزمنة وقيود الكاش التي تمنع بقاء البيانات قديمة أكثر من اللازم.
  /// Cache freshness and size limits.
  static const Duration cacheValidDuration = Duration(hours: 24);
  static const int maxCacheSize = 100 * 1024 * 1024; // 100MB

  /// أنماط التحقق المستخدمة في النماذج وواجهات الإدخال.
  /// Validation patterns reused across forms.
  static const String emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  static const String phonePattern = r'^7[0-9]{8}$';
  static const String namePattern = r'^[a-zA-Z\u0600-\u06FF\s]+$';

  // ═══════════════════════════════════════════════════════════════════
  // Google OAuth Client IDs
  // يجب أن تتطابق مع GoogleClientIds في Backend
  // ═══════════════════════════════════════════════════════════════════
  static const String googleWebClientId = String.fromEnvironment('GOOGLE_WEB_CLIENT_ID');
  static const String googleAndroidClientId = String.fromEnvironment('GOOGLE_ANDROID_CLIENT_ID');
  static const String googleIosClientId = String.fromEnvironment('GOOGLE_IOS_CLIENT_ID');

  // ═══════════════════════════════════════════════════════════════════
  // Facebook OAuth
  // ═══════════════════════════════════════════════════════════════════
  static const String facebookAppId = String.fromEnvironment('FACEBOOK_APP_ID'); // TODO: استبدل بـ App ID الحقيقي

  /// معرف خدمة Apple Sign-In الذي يطابق إعدادات الخادم.
  /// Apple Sign-In service identifier that matches the backend setup.
  static const String appleServiceId = String.fromEnvironment('APPLE_SERVICE_ID');
  static const String appleRedirectUri = String.fromEnvironment('APPLE_REDIRECT_URI');
}
