import 'package:flutter/foundation.dart';
import 'package:tekartik_flutter_todo_scenario_app/todo_app.dart';

import 'src/exp1_setups.dart';

/// The sembast exp1 app, variant `merged`: what an app would ship,
/// sembast_web on the web and a sembast io file elsewhere.
Future<void> main() async {
  todoEnsureInitialized();
  await runTodoApp(
    kIsWeb ? exp1SembastWebSetup('merged') : await exp1SembastIoSetup('merged'),
  );
}
