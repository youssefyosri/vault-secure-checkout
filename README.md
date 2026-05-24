# Vault: Secure Checkout Architecture

[![Watch the Vault Demo](https://github.com/user-attachments/assets/84bf6b6c-2e83-476f-aac0-6db93cd7ee2c)](https://www.youtube.com/shorts/kjZR4btDRWc)

## Overview
A premium frontend is worthless if it cannot securely process revenue. Vault is a highly optimized checkout flow designed to maximize conversion rates while maintaining absolute security. It bypasses clunky webviews in favor of a fully native, high-trust payment gateway.

## Technical Execution
* **Server-Side Security:** Engineered a secure handshake to generate Stripe payment intents server-side, keeping the user entirely inside the native Android environment.
* **Native SDK Styling:** Integrated the native Stripe SDK and overrode the default UI to perfectly match the app's custom "Midnight & Gold" design system, right down to the localized input masking.
* **Reactive Success States:** Leveraged state management to instantly catch the payment success webhooks and seamlessly update the local UI to unlock premium features.

## Tech Stack
* **Frontend:** Flutter
* **State Management:** Riverpod
* **Backend:** Firebase Cloud Functions
* **Payments:** Stripe Native SDK

---

### Local Development Setup
> **Security Note:** To protect production data and payment gateways, environment variables (`.env.dev`, `.env.prod`) and Firebase configuration files (`firebase_options_dev.dart`, `firebase_options_prod.dart`) have been intentionally excluded from this repository.
> Also, you need to dynamically fetch the Stripe Secret Key and Client Secret from a database. Because Stripe advise against hardcoding it, it haave been also removed.
> 
> To run this project locally:
> 1. Initialize your own Firebase project and run `flutterfire configure`.
> 2. Create a `.env.dev` file in the root directory and add your Stripe Test Publishable Key: `STRIPE_PUBLISHABLE_KEY=pk_test_...`
> 3. Run `flutter run`.
