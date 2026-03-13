import 'package:timer/domain/models/timer_type_category.dart';
import 'package:timer/repositories/local/local_repository.dart';

class CategoriesExtend extends LocalRepositoryExtend {
  const CategoriesExtend({required super.repository, required super.tableName});

  @override
  Future<void> createTable() async {
    await (await repository.db).execute('CREATE TABLE $tableName (name TEXT PRIMARY KEY)');
  }

  Future<List<TimerTypeCategory>> getAll() async {
    List<Map> data = await (await repository.db).rawQuery('SELECT * FROM $tableName');
    repository.logData(this, data);
    return data.map((e) => TimerTypeCategory.fromMap(e)).toList();
  }

  Future<void> addCategory(TimerTypeCategory item) async {
    await (await repository.db).rawInsert("INSERT INTO $tableName (name) VALUES ('${item.name}')");
  }
}
