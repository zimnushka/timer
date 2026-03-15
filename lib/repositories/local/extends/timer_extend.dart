import 'package:timer/domain/models/timer_data.dart';
import 'package:timer/repositories/local/local_repository.dart';

class TimerExtend extends LocalRepositoryExtend {
  const TimerExtend({required super.repository, required super.tableName});

  @override
  Future<void> createTable() async {
    await (await repository.db).execute('CREATE TABLE $tableName (startTime TEXT PRIMARY KEY, typeName TEXT, stopTime TEXT NULL)');
  }

  Future<List<TimerData>> getAll() async {
    List<Map> data = await (await repository.db).rawQuery('SELECT * FROM $tableName');
    repository.logData(this, data);
    return data.map((e) => TimerData.fromMap(e)).toList();
  }

  Future<void> addTimer(TimerData item) async {
    await (await repository.db).rawInsert(
      "INSERT INTO $tableName (startTime, typeName, stopTime) VALUES ('${item.startTime.toIso8601String()}', '${item.typeName}', '${item.stopTime?.toIso8601String()}')",
    );
  }

  Future<void> stopTimer(TimerData item, DateTime stopTime) async {
    await (await repository.db).rawUpdate("UPDATE $tableName SET stopTime = ? WHERE startTime = ?", [
      stopTime.toIso8601String(),
      item.startTime.toIso8601String(),
    ]);
  }
}
