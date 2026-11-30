import 'package:tekartik_flutter_todo_scenario_app/todo_app.dart';

import 'src/exp1_setups.dart';

/// The sembast exp1 app, variant `sembast_io`: a file (Android, iOS, macOS,
/// Linux, Windows).
Future<void> main() async {
  todoEnsureInitialized();
  await runTodoApp(await exp1SembastIoSetup('sembast_io'));
}
