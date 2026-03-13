import 'package:timer/domain/models/timer_type.dart';
import 'package:timer/repositories/local/local_repository.dart';

class TypesExtend extends LocalRepositoryExtend {
  const TypesExtend({required super.repository, required super.tableName});

  @override
  Future<void> createTable() async {
    await (await repository.db).execute('CREATE TABLE $tableName (name TEXT PRIMARY KEY, color INTEGER, categoryName TEXT)');
  }

  Future<List<TimerType>> getAll() async {
    List<Map> data = await (await repository.db).rawQuery('SELECT * FROM $tableName');
    repository.logData(this, data);
    return data.map((e) => TimerType.fromMap(e)).toList();
  }

  Future<void> addType(TimerType item) async {
    await (await repository.db).rawInsert(
      "INSERT INTO $tableName (name, color, categoryName) VALUES ('${item.name}', '${item.color.toARGB32()}', '${item.categoryName}')",
    );
  }
}
