import 'dart:async';
import 'dart:developer';

import 'package:sqflite/sqflite.dart';
import 'package:timer/repositories/local/extends/categories_extends.dart';
import 'package:timer/repositories/local/extends/types_extend.dart';
import 'package:timer/repositories/local/extends/timer_extend.dart';

abstract class LocalRepositoryRow {
  Map<String, dynamic> toSqlRow();
}

abstract class LocalRepositoryExtend {
  final LocalRepository repository;
  final String tableName;
  const LocalRepositoryExtend({required this.repository, required this.tableName});

  Future<void> createTable();
}

class LocalRepository {
  late final TypesExtend types;
  late final CategoriesExtend categories;
  late final TimerExtend timers;

  LocalRepository() {
    types = TypesExtend(repository: this, tableName: 'TypesTable');
    categories = CategoriesExtend(repository: this, tableName: 'CategoriesTable');
    timers = TimerExtend(repository: this, tableName: 'TimersTable');
  }

  Database? _database;
  Completer<Database>? _initDataBaseCompleter;
  Future<Database> get db async {
    if (_database != null) return _database!;
    final completer = _initDataBaseCompleter;

    if (completer == null) {
      return _init();
    } else {
      return completer.future;
    }
  }

  Future<Database> _init() async {
    if (_initDataBaseCompleter != null) return _initDataBaseCompleter!.future;
    final completer = Completer<Database>();
    _initDataBaseCompleter = completer;

    Future<Database>(() async {
      logData(null, 'init');
      String databasesPath = await getDatabasesPath();
      if (databasesPath.endsWith('/')) {
        databasesPath = databasesPath.substring(0, databasesPath.length - 1);
      }

      final db = await openDatabase(
        '$databasesPath/app.db',
        version: 1,
        onCreate: (db, version) async {
          _database = db;
          await types.createTable();
          await categories.createTable();
          await timers.createTable();
        },
      );
      _database = db;
      return db;
    }).then((db) {
      completer.complete(db);
    });

    return completer.future;
  }

  void logData(LocalRepositoryExtend? extend, Object val) {
    log('LOCAL ${extend?.tableName ?? ''}  ${val.toString()}');
  }
}
