import 'dart:io';

import 'package:path/path.dart';
import 'package:sembast_exp1_support/sembast_exp1_support.dart';
import 'package:test/test.dart';

void main() {
  test('variants', () {
    expect(exp1Variants.map((variant) => variant.name), [
      'sembast_io',
      'sembast_web',
      'sembast_sqflite',
      'merged',
    ]);
    for (var variant in exp1Variants) {
      expect(basename(variant.dir), 'exp1_app');
      // Each entry point exists.
      expect(
        File(join(variant.dir, variant.target ?? 'lib/main.dart')).existsSync(),
        isTrue,
        reason: variant.name,
      );
    }
    // sqlite on the web: on request.
    expect(exp1ScenarioTool.selectVariants('all', 'web').map((v) => v.name), [
      'sembast_web',
      'merged',
    ]);
    expect(
      exp1ScenarioTool.selectVariants('sembast_sqflite', 'web').single.webPort,
      8782,
    );
    expect(exp1ScenarioTool.selectVariants('all', 'linux').map((v) => v.name), [
      'sembast_io',
      'sembast_sqflite',
      'merged',
    ]);
    expect(exp1ScenarioTool.parser.parse([]).option('variant'), 'merged');
  });
}
