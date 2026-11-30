import 'package:tekartik_flutter_todo_scenario_app/todo_app.dart';

import 'src/exp1_setups.dart';

/// The sembast exp1 app, variant `sembast_sqflite`: SQLite, on every
/// platform.
Future<void> main() async {
  todoEnsureInitialized();
  await runTodoApp(await exp1SembastSqfliteSetup('sembast_sqflite'));
}
