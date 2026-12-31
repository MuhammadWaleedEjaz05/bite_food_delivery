import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

/// Runtime environment URLs and compile-time keys passed via `--dart-define`.
class FaKeys {
  FaKeys._();

  static const int _port = 0;
  static const String _productionUrl = String.fromEnvironment('API_BASE_URL');
  static const String _physicalUrl = String.fromEnvironment('API_PHYSICAL_URL');
  static const String _androidEmulatorUrl = 'http://10.0.2.2:$_port';
  static const String _iosEmulatorUrl = 'http://127.0.0.1:$_port';
  static const String _webUrl = 'http://localhost:$_port';
  static bool _isPhysicalDevice = false;

  // Client-side Stripe configuration passed via --dart-define (never commit real keys).
  // WARNING: Embedding a Stripe secret key in a client app exposes it to reverse engineering.
  // Use test keys (sk_test_...) only for serverless development/testing; move PaymentIntent
  // creation back to a server before shipping live payments (sk_live_...).
  static const String stripePublishableKey = String.fromEnvironment(
    'STRIPE_PUBLISHABLE_KEY',
  );
  static const String stripeSecretKey = String.fromEnvironment(
    'STRIPE_SECRET_KEY',
  );

  static Future<void> init() async {
    if (kIsWeb) return;
    try {
      final deviceInfo = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        _isPhysicalDevice = androidInfo.isPhysicalDevice;
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        _isPhysicalDevice = iosInfo.isPhysicalDevice;
      }
    } catch (_) {
      _isPhysicalDevice = false;
    }
  }

  static String get baseUrl {
    if (kReleaseMode) {
      return _productionUrl;
    }
    if (kIsWeb) {
      return _webUrl;
    }
    if (Platform.isAndroid) {
      return _isPhysicalDevice ? _physicalUrl : _androidEmulatorUrl;
    }
    if (Platform.isIOS) {
      return _isPhysicalDevice ? _productionUrl : _iosEmulatorUrl;
    }
    return _webUrl;
  }
}
