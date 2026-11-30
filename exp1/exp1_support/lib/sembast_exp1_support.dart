/// Scenario tool of the sembast exp1 app: its variants, one per sembast
/// implementation, run by the shared todo scenarios
/// (`tekartik_flutter_todo_scenario`).
library;

import 'package:dev_build/shell.dart';
import 'package:path/path.dart';
import 'package:tekartik_flutter_todo_scenario/todo_scenario.dart';

/// The exp1 folder, found from the current directory or the script.
String get exp1Dir => todoFindDir(join('exp1_app', 'pubspec.yaml'));

const _ioPlatforms = {'android', 'ios', 'macos', 'linux', 'windows'};

TodoVariant _variant(
  String name,
  Set<String> platforms, {
  String? target,
  int? webPort,
  TodoHeldWrite heldWrite = TodoHeldWrite.rolledBack,
  Map<String, TodoHeldWrite> heldWriteByPlatform = const {},
  Set<String> onRequestPlatforms = const {},
  Set<String> noResetAfterHotRestartOn = const {},
}) => TodoVariant(
  name,
  platforms,
  dir: join(exp1Dir, 'exp1_app'),
  target: target,
  // The storage of a browser is per origin (port included): fixed ports.
  webPort: webPort,
  onRequestPlatforms: onRequestPlatforms,
  createArguments: const ['--org', 'com.tekartik.exp1'],
  heldWrite: heldWrite,
  heldWriteByPlatform: heldWriteByPlatform,
  noResetAfterHotRestartOn: noResetAfterHotRestartOn,
);

/// The variants: one app, one entry point per sembast implementation.
///
/// A held write (a transaction whose callback never returns) is rolled back
/// by every implementation, the default expectation: a sembast transaction
/// writes at its end.
final exp1Variants = [
  // A file.
  _variant('sembast_io', _ioPlatforms, target: 'lib/main_sembast_io.dart'),
  // IndexedDB.
  _variant(
    'sembast_web',
    {'web'},
    target: 'lib/main_sembast_web.dart',
    webPort: 8781,
    // sembast_web cannot delete a database another connection has open:
    // after a hot restart, the one of the previous run.
    noResetAfterHotRestartOn: const {'web'},
  ),
  // SQLite.
  _variant(
    'sembast_sqflite',
    {..._ioPlatforms, 'web'},
    target: 'lib/main_sembast_sqflite.dart',
    webPort: 8782,
    // On the web (sqlite in a worker): when asked, `-v all` leaves it out.
    onRequestPlatforms: const {'web'},
  ),
  // sembast_web on the web, a file elsewhere.
  _variant(
    'merged',
    {..._ioPlatforms, 'web'},
    webPort: 8784,
    noResetAfterHotRestartOn: const {'web'},
  ),
];

/// The sqflite web binaries (`sqlite3.wasm`, `sqflite_sw.js`) of the app
/// for the web, used by the sembast_sqflite variant: the setup rebuilds the
/// worker when the version of sqflite_common_ffi_web changed (a cached copy
/// otherwise).
Future<void> exp1Prepare(TodoVariant variant, String platform) async {
  if (platform == 'web') {
    await Shell(workingDirectory: variant.dir)
        .run('dart run sqflite_common_ffi_web:setup');
  }
}

/// The exp1 scenario tool.
final exp1ScenarioTool = todoScenarioTool(
  variants: exp1Variants,
  prepare: exp1Prepare,
  defaultVariant: 'merged',
);
