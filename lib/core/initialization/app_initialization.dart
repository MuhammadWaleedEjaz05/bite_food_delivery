import 'package:bite_food_delivery/app/constants/app_constants.dart';
import 'package:bite_food_delivery/app/constants/fa_keys.dart';
import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/core/services/firebase/fcm_initialize.dart';
import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:bite_food_delivery/firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppInitialization {
  AppInitialization._();

  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    await FaKeys.init();
    await AppConstants.init();
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(firebaseBackgroundMessageHandler);
    if (FaKeys.stripePublishableKey.isNotEmpty) {
      Stripe.publishableKey = FaKeys.stripePublishableKey;
    }
    final preferences = await SharedPreferences.getInstance();
    await Di.init(
      database: FirebaseFirestore.instance,
      preferences: preferences,
    );
    await Di.sl<StorageHelper>().init();
    await Future.wait([
      if (FaKeys.stripePublishableKey.isNotEmpty)
        Stripe.instance.applySettings(),
      NotificationService.instance.initialize(),
      initializeFCM(database: Di.sl<FirebaseFirestore>()),
    ]);
  }
}
