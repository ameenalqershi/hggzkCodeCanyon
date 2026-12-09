import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hggzk/app/app.dart';
import 'package:hggzk/app/bloc/app_bloc.dart';
import 'package:hggzk/app/dependency_injection/injection_container.dart' as di;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory cacheDirectory;

  setUpAll(() async {
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();
    cacheDirectory = await Directory.systemTemp.createTemp();
    Hive.init(cacheDirectory.path);
    SharedPreferences.setMockInitialValues({});
    await di.init();
    AppBloc.initialize();
  });

  tearDownAll(() async {
    await Hive.close();
    await cacheDirectory.delete(recursive: true);
  });

  testWidgets('starts the traveler app in English', (tester) async {
    await tester.pumpWidget(const HggzkApp());
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.locale?.languageCode, 'en');
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 5));
  });
}
