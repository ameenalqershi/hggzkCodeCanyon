# Hggzk · حجزك

Hggzk is a reservation platform with a traveler app, a property management app and a shared API. This repository is the working source for the CodeCanyon edition.

| Component | Source | Platform |
| --- | --- | --- |
| Traveler app | [hggzk_app](hggzk_app) | Flutter |
| Property management | [hggzkportal_app](hggzkportal_app) | Flutter |
| API and tests | [backend/backend.sln](backend/backend.sln) | ASP.NET Core 8, PostgreSQL and Redis |

Start with the [buyer configuration guide](docs/setup.md). Both apps offer English and Arabic. A new installation starts in English. A saved Arabic selection takes precedence on relaunch.

## العربية

يضم المشروع تطبيق المسافر وبوابة إدارة العقارات وخادم الحجوزات. تبدأ النسخة الجديدة بالإنجليزية ويمكن اختيار العربية من الإعدادات. يوضح [دليل الإعداد](docs/setup.md) ما يحتاج إلى حساب أو مفتاح يخص المشتري.

## Source

The three components were extracted from source revision `c95ea412d67b62066b685cabdfb15d189db32c80` with independent Git history. Release signing, uploads, the prebuilt web client and deployment-specific configuration are outside this source package. Mobile store builds and payment-provider acceptance are tracked separately from this initial import.
