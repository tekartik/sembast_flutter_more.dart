import 'dart:io';

import 'package:path/path.dart';
import 'package:sembast/sembast_io.dart';
import 'package:sembast/sembast_memory.dart';
import 'package:sembast_exp1_common/sembast_exp1_common.dart';
import 'package:tekartik_flutter_todo_scenario/todo_store_test.dart';
import 'package:test/test.dart';

void main() {
  group('memory', () {
    var factory = newDatabaseFactoryMemory();
    todoStoreTests(() => SembastTodoStore(factory));
  });

  group('io (file)', () {
    var name = join(
      Directory.systemTemp.path,
      'sembast_exp1_common_test',
      exp1DbName,
    );
    todoStoreTests(() => SembastTodoStore(databaseFactoryIo, name: name));
  });

  test('changes are told when watching', () async {
    var factory = newDatabaseFactoryMemory();
    expect(SembastTodoStore(factory).externalChanges, isNull);

    var store = SembastTodoStore(factory, watch: true);
    await store.open();
    var changes = 0;
    var subscription = store.externalChanges!.listen((_) => changes++);
    // Both stores emit once at first.
    await Future<void>.delayed(const Duration(milliseconds: 100));
    var initial = changes;
    expect(initial, greaterThan(0));

    var listId = await store.addList('List');
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(changes, greaterThan(initial));
    var afterList = changes;
    await store.addTask(listId, 'Task');
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(changes, greaterThan(afterList));

    await subscription.cancel();
    await store.close();
  });
}
