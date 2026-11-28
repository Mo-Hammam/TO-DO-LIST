import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Databasesql {
  Database? database;

  Future<Database> initalBase() async {
    String firstPath = await getDatabasesPath();
    String nameBase = "task.db";
    String path = join(firstPath, nameBase);

    database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute("""
      CREATE TABLE task (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        descp TEXT NOT NULL,
        date TEXT NOT NULL,

        priority TEXT NOT NULL
        CHECK(priority IN ('Low','High','Medium')),

        Status TEXT NOT NULL DEFAULT 'notStarted'
        CHECK(Status IN (
          'Completed',
          'In progress',
          'Pending',
          'notStarted'
        )),

        progress REAL NOT NULL DEFAULT 0
      )
    """);
      },
    );
    return database!;
  }

  Future<Database> get checkBase async {
    database ??= await initalBase();
    return database!;
  }

  Future<int> insertBase(String sql, List args) async {
    Database mybase = await checkBase;
    int response = await mybase.rawInsert(sql, args);

    return response;
  }

  Future<int> deleteBase(String sql) async {
    Database mybase = await checkBase;
    int response = await mybase.rawDelete(sql);

    return response;
  }

  Future<int> updateBase(String sql) async {
    Database mybase = await checkBase;
    int response = await mybase.rawUpdate(sql);

    return response;
  }

  Future<List<Map>> selectBase(String sql) async {
    Database mybase = await checkBase;
    List<Map> response = await mybase.rawQuery(sql);

    return response;
  }
}
