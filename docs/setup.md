# Buyer configuration · إعداد نسخة المشتري

## API

Install the .NET 8 SDK specified in the root `global.json`. Prepare a PostgreSQL database with the PostGIS, postgis_topology, pg_trgm and btree_gist extensions available. Schema migrations install these extensions, so the setup role needs permission to create them or a database administrator must install them first. PostgreSQL is the default search engine. Configure [Redis](../backend/docs/infrastructure/redis-stack-setup.md) for features that use its cache or RediSearch. Supply these environment variables to the API process.

| Variable | Value supplied by the operator |
| --- | --- |
| `ConnectionStrings__DefaultConnection` | PostgreSQL connection string for the application database |
| `ConnectionStrings__Redis` | Redis connection string for this deployment |
| `JwtSettings__Secret` | A unique signing secret generated with a cryptographically secure generator, for example `openssl rand -base64 48` |
| `JwtSettings__Issuer`, `JwtSettings__Audience` | Token issuer and audience. The checked-in defaults work together. |

From the repository root run `dotnet build backend/backend.sln`, then `dotnet run --project backend/hggzk.Api`. Use an empty development database on the first run. Startup initializes the schema and the Admin, Owner, Staff and Client role definitions. Creating an administrator account is a separate operation. Demo seeding requires both the Development environment and `Demo__Seed=true`. Seeded example identities have no working default password.

## Flutter apps

Use Flutter 3.41.9 and run `flutter pub get --enforce-lockfile` inside each app directory. Register each app's package and bundle identifiers in your Firebase project, then place its own `google-services.json` in `android/app/` and `GoogleService-Info.plist` in `ios/Runner/`. Provide the files to local builds or CI through private configuration.

Pass the device-reachable API root, for example `flutter run --dart-define=BASE_URL=https://api.example.com/`. The default is localhost. An Android emulator can reach a host development server at `http://10.0.2.2:5000/` if the server listens there. Use HTTPS for a deployed API.

| Integration | Buyer configuration |
| --- | --- |
| Google Maps | Set the Gradle property `MAPS_API_KEY` in the user's Gradle properties. Set the Xcode build setting of the same name for iOS. Restrict each key to its intended platform. |
| Google Places in the portal | Pass `--dart-define=GOOGLE_PLACES_API_KEY=…` to the portal build. |
| Social sign-in | Supply the applicable Dart defines from each app's `lib/core/constants/app_constants.dart`. Match the OAuth clients, URL schemes, Facebook Android strings, Apple callback and API provider configuration to the buyer's accounts. Set iOS build settings GOOGLE_IOS_CLIENT_ID, GOOGLE_REVERSED_CLIENT_ID, FACEBOOK_APP_ID and FACEBOOK_CLIENT_TOKEN as applicable. |
| Store signing | Create the buyer's own Android keystore and Apple certificates/profiles. Configure release signing and verify the signing identity before distribution. |
| Wallets | Follow the [buyer wallet guide](wallets.md) for provider settings, currencies and sandbox acceptance. Locate Jwali, SabaCash and Flosk under `backend/hggzk.Infrastructure/Services/Wallets/`. Confirm onboarding, currency, sandbox credentials, status and refund support with each provider. The existing [flow reference](../backend/docs/payments/Documentation/WalletFlows.md) covers Jwali and SabaCash. The general gateway's verification and refund operations are incomplete. |

## تعليمات المشتري

1. جهّز قاعدة PostgreSQL وRedis للمشروع، واضبط اتصال الخادم وسر JWT من متغيرات البيئة في الجدول الأول.
2. ابنِ الحل من جذر المستودع، وشغّل الخادم أول مرة على قاعدة تطوير فارغة. تستخدم البيانات التجريبية قاعدة تطوير مخصصة.
3. أنشئ تطبيقَي Firebase بمعرّفاتك، وضع ملفات كل تطبيق في مساره، ثم شغّل Flutter مع عنوان API يمكن للجهاز الوصول إليه.
4. اربط الخرائط وتسجيل الدخول والتوقيع بحساباتك. لكل محفظة عقد وإعدادات واختبارات مستقلة؛ تحقّق من التحصيل والاستعلام والاسترداد مع المزوّد قبل تشغيل المدفوعات الفعلية.

## Verification

Build the API and run the database-backed tests using a disposable PostgreSQL database. Set `HGGZK_TEST_DATABASE` to its connection string, then run `dotnet test backend/backend.sln`. Search and authentication integration cases expect migrated tables and populated test data. Use the development-only seed option on the test database where needed.

Run `python3 hggzk_app/tool/check_translations.py` from the repository root to check that both traveler catalogs contain the same message keys, files and substitution parameters.
