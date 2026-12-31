import 'package:bite_food_delivery/app/app.dart';
import 'package:bite_food_delivery/core/initialization/app_initialization.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  await AppInitialization.init();
  runApp(const App());
}
