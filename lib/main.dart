import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'state/account_providers.dart';
import 'state/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const ToeflMasterApp(),
    ),
  );
  // Account restore, push and sync start after the first frame so a slow
  // network never delays the app.
  await startServices(container);
}
