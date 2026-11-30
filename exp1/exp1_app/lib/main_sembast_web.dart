import 'package:tekartik_flutter_todo_scenario_app/todo_app.dart';

import 'src/exp1_setups.dart';

/// The sembast exp1 app, variant `sembast_web`: IndexedDB (web).
Future<void> main() async {
  todoEnsureInitialized();
  await runTodoApp(exp1SembastWebSetup('sembast_web'));
}
