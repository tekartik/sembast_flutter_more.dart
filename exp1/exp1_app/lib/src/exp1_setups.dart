import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast_io.dart' show databaseFactoryIo;
import 'package:sembast_exp1_common/sembast_exp1_common.dart';
import 'package:sembast_sqflite/sembast_sqflite.dart'
    show getDatabaseFactorySqflite;
import 'package:sembast_web/sembast_web.dart' show databaseFactoryWeb;
import 'package:sqflite/sqflite.dart' show databaseFactorySqflitePlugin;
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart'
    show databaseFactoryFfiWeb;
import 'package:sqflite_ffi/sqflite_ffi.dart' show sqfliteDatabaseFactoryFfi;
import 'package:tekartik_flutter_todo_scenario_app/todo_app.dart';

/// sembast io: one file in the application support directory. Not on the
/// web.
Future<TodoAppSetup> exp1SembastIoSetup(String variant) async {
  var dir = await getApplicationSupportDirectory();
  return TodoAppSetup(
    variant: variant,
    implementation: 'sembast io (file)',
    store: SembastTodoStore(
      databaseFactoryIo,
      name: join(dir.path, 'sembast_io', exp1DbName),
    ),
  );
}

/// sembast_web: IndexedDB, shared between the tabs. The store listens to
/// the query streams of sembast, which also emit for the changes of the
/// other tabs.
TodoAppSetup exp1SembastWebSetup(String variant) => TodoAppSetup(
  variant: variant,
  implementation: 'sembast_web (IndexedDB)',
  store: SembastTodoStore(databaseFactoryWeb, watch: true),
);

/// sembast_sqflite: SQLite, through the sqflite plugin on Android, iOS and
/// macOS, sqflite_ffi on Linux and Windows, sqflite_common_ffi_web (wasm in
/// a shared worker) on the web.
Future<TodoAppSetup> exp1SembastSqfliteSetup(String variant) async {
  if (kIsWeb) {
    return TodoAppSetup(
      variant: variant,
      implementation:
          'sembast_sqflite on sqflite_common_ffi_web (wasm, worker)',
      store: SembastTodoStore(getDatabaseFactorySqflite(databaseFactoryFfiWeb)),
    );
  }
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
    case TargetPlatform.iOS:
    case TargetPlatform.macOS:
      return TodoAppSetup(
        variant: variant,
        implementation: 'sembast_sqflite on the sqflite plugin',
        store: SembastTodoStore(
          getDatabaseFactorySqflite(databaseFactorySqflitePlugin),
        ),
      );
    case TargetPlatform.linux:
    case TargetPlatform.windows:
    case TargetPlatform.fuchsia:
      // The default databases path of sqflite_ffi is in the current
      // directory.
      var factory = sqfliteDatabaseFactoryFfi;
      var supportDir = await getApplicationSupportDirectory();
      await factory.setDatabasesPath(join(supportDir.path, 'sembast_sqflite'));
      return TodoAppSetup(
        variant: variant,
        implementation: 'sembast_sqflite on sqflite_ffi (sqlite3 bundled)',
        store: SembastTodoStore(getDatabaseFactorySqflite(factory)),
      );
  }
}
