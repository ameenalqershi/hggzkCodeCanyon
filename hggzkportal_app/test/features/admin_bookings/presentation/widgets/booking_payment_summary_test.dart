import 'package:hggzkportal/core/enums/booking_status.dart';
import 'package:hggzkportal/core/enums/payment_method_enum.dart';
import 'package:hggzkportal/features/admin_bookings/domain/entities/booking.dart';
import 'package:hggzkportal/features/admin_bookings/domain/entities/booking_details.dart';
import 'package:hggzkportal/features/admin_bookings/presentation/widgets/booking_payment_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hggzkportal/core/localization/app_localizations.dart';
import 'package:hggzkportal/core/utils/formatters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('BookingPaymentSummary', () {
    for (final language in ['en', 'ar']) {
      testWidgets('renders the partial balance in $language', (tester) async {
        const totalPrice = Money(
          amount: 300,
          currency: 'USD',
          formattedAmount: 'USD 300.00',
        );

        final booking = Booking(
          id: 'b-1',
          userId: 'u-1',
          unitId: 'unit-1',
          checkIn: DateTime(2024, 1, 1),
          checkOut: DateTime(2024, 1, 4),
          guestsCount: 2,
          totalPrice: totalPrice,
          status: BookingStatus.confirmed,
          bookedAt: DateTime(2023, 12, 20),
          userName: 'Guest One',
          unitName: 'Luxury Suite',
          userEmail: 'guest@example.com',
          userPhone: '+1234567890',
        );

        const paymentMoney = Money(
          amount: 150,
          currency: 'USD',
          formattedAmount: 'USD 150.00',
        );

        final payment = Payment(
          id: 'p-1',
          bookingId: booking.id,
          amount: paymentMoney,
          transactionId: 'txn-1',
          method: PaymentMethod.cash,
          status: PaymentStatus.successful,
          paymentDate: DateTime(2023, 12, 21),
        );

        final details = BookingDetails(
          booking: booking,
          payments: [payment],
          services: const [],
        );

        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(language),
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates
            ],
            home: Scaffold(
              body: BookingPaymentSummary(
                booking: booking,
                bookingDetails: details,
              ),
            ),
          ),
        );

        expect(
            find.text(Formatters.formatCurrency(300, 'USD')), findsNWidgets(2));
        expect(
            find.text(Formatters.formatCurrency(150, 'USD')), findsNWidgets(2));
        expect(find.text(language == 'en' ? 'Partially paid' : 'دفعة جزئية'),
            findsOneWidget);
        expect(find.text(language == 'en' ? 'Paid in full' : 'مدفوع بالكامل'),
            findsNothing);
      });
    }
  });
}
