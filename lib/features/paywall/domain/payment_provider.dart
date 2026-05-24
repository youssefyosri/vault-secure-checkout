import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/stripe_service.dart';

class PaymentController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() {
    return const AsyncData(null);
  }

  Future<void> initiateCheckout() async {
    state = const AsyncLoading();

    try {
      final service = ref.read(stripeServiceProvider);
      await service.processPremiumSubscription();

      // Payment Success
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}

final paymentProvider = NotifierProvider<PaymentController, AsyncValue<void>>(PaymentController.new);