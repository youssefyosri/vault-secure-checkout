import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../env/app_config.dart';

class StripeService {
  final Dio _stripeDio = Dio(
    BaseOptions(
      baseUrl: 'https://api.stripe.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      contentType: 'application/x-www-form-urlencoded',
    ),
  );

  Future<void> processPremiumSubscription() async {
    try {
      //TODO: Fetch from actual database. This part was removed for security reason.
      String stripeSecret = "sample";

      final response = await _stripeDio.post(
        '/v1/payment_intents',
        data: {
          'amount': '9900',
          'currency': 'usd',
          'automatic_payment_methods[enabled]': 'true',
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer $stripeSecret',
          },
        ),
      );

      final String clientSecret = response.data['client_secret'];

      if (clientSecret.isEmpty) {
        throw Exception('Failed to retrieve client secret from Stripe.');
      }

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Vault Security',
          style: ThemeMode.dark,
          appearance: const PaymentSheetAppearance(
            colors: PaymentSheetAppearanceColors(
              background: Color(0xFF0A1128),
              primary: Color(0xFFD4AF37),
              componentBackground: Color(0xFF16203B),
              componentText: Color(0xFFFFFFFF),
            ),
          ),
        ),
      );

      await Stripe.instance.presentPaymentSheet();

      return;

    } on StripeException catch (e) {
      throw Exception('Transaction Cancelled: ${e.error.localizedMessage}');
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data['error']['message'] ?? e.message;
      throw Exception('Secure Uplink Failed: $errorMessage');
    } catch (e) {
      throw Exception('System Error: $e');
    }
  }
}

final stripeServiceProvider = Provider((ref) {
  return StripeService();
});