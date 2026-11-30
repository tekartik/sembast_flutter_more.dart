import 'package:dev_build/package.dart';
import 'package:path/path.dart';

Future main() async {
  for (var dir in [
    'sembast_flutter',
    'cloud_firestore_type_adapters',
    'notepad_stress_app',
    'sembast_db_explorer',
    join('sembast_db_explorer', 'sembast_db_explorer_app'),
    // exp1: the tests of the store, format and analyze for the app (the
    // scenario tool needs devices, run it manually)
    join('exp1', 'exp1_common'),
    join('exp1', 'exp1_app'),
    join('exp1', 'exp1_support'),
  ]) {
    await packageRunCi(join('..', dir));
  }
  await packageRunCi('.');
}
