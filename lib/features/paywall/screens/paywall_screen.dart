import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/payment_provider.dart';

class PaywallScreen extends ConsumerWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goldAccent = Theme.of(context).colorScheme.primary;
    final paymentState = ref.watch(paymentProvider);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text('VAULT'),
      ),
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: goldAccent.withValues(alpha: 0.15),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),

                  const Text(
                    'SECURE YOUR\nASSETS',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 4.0,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Upgrade to Vault Premium for military-grade encryption and unlimited cloud storage.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).textTheme.bodySmall?.color?.withValues(alpha: 0.7),
                      height: 1.5,
                    ),
                  ),

                  const Spacer(),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        padding: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.03),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          children: [
                            const Text(
                              'PREMIUM TIER',
                              style: TextStyle(
                                letterSpacing: 2.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '\$',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: goldAccent,
                                  ),
                                ),
                                const Text(
                                  '99',
                                  style: TextStyle(
                                    fontSize: 56,
                                    fontWeight: FontWeight.w900,
                                    height: 1.0,
                                  ),
                                ),
                              ],
                            ),
                            const Text(
                              'LIFETIME ACCESS',
                              style: TextStyle(fontSize: 12, letterSpacing: 1.5),
                            ),
                            const SizedBox(height: 32),

                            _buildFeatureRow(context, 'End-to-End Encryption'),
                            _buildFeatureRow(context, 'Unlimited Vault Storage'),
                            _buildFeatureRow(context, 'Priority 24/7 Support'),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  ElevatedButton(
                    onPressed: paymentState.isLoading ? null : () async {
                      await ref.read(paymentProvider.notifier).initiateCheckout();

                      if (context.mounted) {
                        final currentState = ref.read(paymentProvider);

                        currentState.when(
                          data: (_) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('PAYMENT SUCCESSFUL. VAULT UNLOCKED.'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                          error: (err, stack) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(err.toString()),
                                backgroundColor: Colors.red.shade900,
                              ),
                            );
                          },
                          loading: () {},
                        );
                      }
                    },
                    child: paymentState.isLoading
                        ? const CircularProgressIndicator(color: Color(0xFF0A1128)) // Dark spinner on gold button
                        : const Text('UNLOCK PREMIUM NOW'),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock_outline, size: 14, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(
                        'Secured by Stripe',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.withValues(alpha: 0.8),
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            color: Theme.of(context).colorScheme.primary,
            size: 20,
          ),
          const SizedBox(width: 16),
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}