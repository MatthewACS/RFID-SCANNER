import 'dart:async';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

import '../models/scanned_tag.dart';
import '../models/write_history.dart';
import '../models/device_log.dart';
import 'scanned_tag_dao.dart';
import 'write_history_dao.dart';
import 'device_log_dao.dart';

part 'app_database.g.dart'; // Generated code

@Database(version: 1, entities: [ScannedTag, WriteHistory, DeviceLog])
abstract class AppDatabase extends FloorDatabase {
  ScannedTagDao get scannedTagDao;
  WriteHistoryDao get writeHistoryDao;
  DeviceLogDao get deviceLogDao;

  static Future<AppDatabase> databaseBuilder(String name) async {
    final database = await $FloorAppDatabase
        .databaseBuilder(name)
        .addMigrations([]) // Add migrations here when schema changes
        .build();
    return database;
  }
}
