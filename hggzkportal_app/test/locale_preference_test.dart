import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hggzkportal/core/localization/locale_manager.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(() => GetIt.instance.reset());

  Future<void> configure(Map<String, Object> values) async {
    SharedPreferences.setMockInitialValues(values);
    GetIt.instance.registerSingleton<SharedPreferences>(
      await SharedPreferences.getInstance(),
    );
  }

  test('starts in English with no preference', () async {
    await configure({});
    expect((await LocaleManager.getInitialLocale()).languageCode, 'en');
  });

  test('restores Arabic from a previous installation', () async {
    await configure({'preferred_language': 'ar'});
    expect((await LocaleManager.getInitialLocale()).languageCode, 'ar');
    expect(LocaleManager.getCurrentLocale().languageCode, 'ar');
  });

  test(
    'uses English for an unsupported preference and saves changes',
    () async {
      await configure({'preferred_language': 'xx'});
      expect((await LocaleManager.getInitialLocale()).languageCode, 'en');
      await LocaleManager.setLocale(const Locale('ar'));
      expect((await LocaleManager.getInitialLocale()).languageCode, 'ar');
    expect(LocaleManager.getCurrentLocale().languageCode, 'ar');
      await LocaleManager.setLocale(const Locale('en'));
      expect((await LocaleManager.getInitialLocale()).languageCode, 'en');
    },
  );
}
