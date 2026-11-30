//   import 'package:user_app/user/core/services/stripe_service.dart';

// class MakePayment {
//   final StripeService stripeService;

//   MakePayment(this.stripeService);

//   Future<void> call({
//     required int amount,
//     required String currency,
//   }) async {
//     await stripeService.makePayment(
//       amount: amount,
//       currency: currency,
//     );
//   }
// }
import 'package:user_app/user/core/services/stripe_service.dart';

class MakePayment {
  final StripeService stripeService;

  MakePayment(this.stripeService);

  Future<void> call({
    required String doctorId,
  }) async {
    await stripeService.makePayment(
      doctorId: doctorId,
    );
  }
}