
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class StripeService {
  static const String _paymentUrl =
      'https://medivo-payment.abhinandri864.workers.dev/create-payment-intent';

  Future<void> makePayment({
    required String doctorId,
  }) async {
    final clientSecret = await _createPaymentIntent(doctorId);

    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientSecret,
        merchantDisplayName: 'Medivo',
      ),
    );

    await Stripe.instance.presentPaymentSheet();
  }

  Future<String> _createPaymentIntent(String doctorId) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('User not authenticated');
    }

    final idToken = await user.getIdToken();

    if (idToken == null) {
      throw Exception('Unable to authenticate user');
    }

    final response = await http.post(
      Uri.parse(_paymentUrl),
      headers: {
        'Authorization': 'Bearer $idToken',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'doctorId': doctorId,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode != 200) {
      throw Exception(data['error'] ?? 'Payment creation failed');
    }

    final clientSecret = data['clientSecret'];

    if (clientSecret is! String || clientSecret.isEmpty) {
      throw Exception('Invalid payment response');
    }

    return clientSecret;
  }
}