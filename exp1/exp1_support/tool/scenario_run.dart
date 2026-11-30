/// Runs the scenarios of the sembast exp1 app on a device: the app is launched
/// in debug with `flutter run --machine` (hot reload, hot restart, stop) and
/// driven with flutter_driver through its widget ids.
///
/// ```bash
/// # all the scenarios of the merged variant on the host desktop
/// dart run tool/scenario_run.dart
/// # one variant, one device, some scenarios
/// dart run tool/scenario_run.dart -v sembast_sqflite -d chrome -s crud,hot-restart
/// # every variant on the device
/// dart run tool/scenario_run.dart -v all -d chrome
/// # two windows of one Chrome, on the desktop to watch them
/// dart run tool/scenario_run.dart -v sembast_web -d chrome -s two-tabs --chrome visible
/// # variants, scenarios and devices
/// dart run tool/scenario_run.dart --list
/// ```
library;

import 'package:sembast_exp1_support/sembast_exp1_support.dart';

Future<void> main(List<String> arguments) => exp1ScenarioTool.main(arguments);
