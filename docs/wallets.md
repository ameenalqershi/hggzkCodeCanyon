# Wallet setup for buyers · إعداد المحافظ للمشتري

Start with a provider-issued **sandbox merchant account**. Ask the provider which countries, currencies, operations and settlement accounts your contract covers. Configure the API process with the values for that account. ASP.NET Core maps a double underscore in an environment variable to a colon in a configuration key. For example, `SabaCash__TerminalId` sets `SabaCash:TerminalId`. Keep provider passwords, merchant keys and OAuth secrets on the server.

| Provider | Settings to obtain from the provider | Booking flow in this version |
| --- | --- | --- |
| Jwali · جوالي | `Jwali:BaseUrl`, `OAuthClientId`, `OAuthClientSecret`, `OrgID`, `ClientID`, `UserID`, `UserPwd` under the Jwali section. Confirm wallet and merchant domain names and endpoint paths. | The booking handler accepts YER, SAR and USD if enabled in system currencies. The adapter supports voucher inquiry and collection. Confirm settlement for each contracted currency separately. |
| SabaCash · سبأ كاش | `SabaCash:BaseUrl`, `Username`, `Password`, `TerminalId` under the SabaCash section. Match `CurrencyId` and the login, online payment, adjustment check and return paths to the merchant contract. | The booking handler accepts YER. Initiation and confirmation are separate. Retain the pending payment reference between the steps. |
| Flosk · فلوسك | `Flosk:BaseUrl`, `MerchantPhone`, `MerchantShortCode` and the provider-issued `Key`. Configure the merchant source wallet for each currency, for example `Flosk__SourceWalletIds__USD`. | The service checks the currency against its configured source wallet. The adapter has purchase, confirmation and refund operations. Confirm key enrollment with the provider before testing purchases. |

SabaCash reads supported fields from system settings before server configuration. Flosk also reads selected merchant and source-wallet fields from system settings. When replacing an account, review both sources for stale overrides. Use separate deployment configuration for sandbox and production.

## Acceptance before enabling a wallet

1. Create a pending booking in an enabled currency. Record the amount, currency and booking reference.
2. Test a sandbox success, customer refusal, expired confirmation and an unsupported currency. Verify the provider reference and the booking balance after each case.
3. Repeat the confirmation after a timeout. Reconcile the original transaction before retrying a debit.
4. Exercise refunds through the provider-specific route for the original payment. Confirm the customer's wallet received the credit and the booking ledger records it once. Generic verification and refund methods in `PaymentGatewayService` return an unimplemented result. Record which operations actually passed for each merchant.

## Replacing a provider

The traveler's selection UI is in `hggzk_app/lib/features/booking/presentation/widgets/payment_methods_widget.dart`. Trace the selected enum into `ProcessPaymentCommandHandler` and its provider contract in `backend/hggzk.Application/Contracts/Services/Wallets/`. Register the buyer's adapter in `InfrastructureServiceCollectionExtensions` and check refund dispatch in `RefundPaymentCommandHandler`. Keep stored enum values and the refund path for historical transactions when retiring a provider. Remove the retired method from new checkout options and reject new requests for it on the server. Run the acceptance cases with both English and Arabic selected.

## خطوات المشتري

- اطلب حساب تاجر تجريبيًا من المزوّد، وحدد معه عملات التحصيل والاسترداد. أدخل القيم في إعدادات الخادم تحت القسم المبين في الجدول. راجع إعدادات النظام أيضًا عند تبديل حساب سبأ كاش أو فلوسك لأن قيمًا محفوظة هناك قد تتقدم على متغيرات البيئة.
- في جوالي تحقق من عملة الحجز وحساب التسوية لكل من الريال اليمني والريال السعودي والدولار الذي يدعمه عقدك. يقبل مسار سبأ كاش الريال اليمني. في فلوسك اربط كل عملة بمحفظة المصدر المخصصة لها.
- نفّذ حجزًا تجريبيًا ثم اختبر الدفع الناجح والمرفوض وانتهاء التأكيد وتكراره. طابق المبلغ والعملة والمرجع بين سجل الحجز وكشف التاجر. اختبر الاسترداد من مسار المحفظة نفسها وسجّل النتيجة قبل تفعيلها للعملاء.
- عند الاستبدال حدّث واجهة اختيار وسيلة الدفع وعقد الخدمة وتسجيلها في الخادم ومعالج الدفع والاسترداد. أوقف قبول حجوزات جديدة بالمزوّد القديم واحتفظ بمسار معالجة المدفوعات السابقة.
