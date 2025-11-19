import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/lead.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDB('leads.db');
    return _db!;
  }

  Future<Database> _initDB(String fileName) async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, fileName);
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE leads (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        contact TEXT NOT NULL,
        notes TEXT,
        status TEXT NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertLead(Lead lead) async {
    final database = await db;
    return await database.insert('leads', lead.toMap());
  }

  Future<List<Lead>> getAllLeads() async {
    final database = await db;
    final res = await database.query('leads', orderBy: 'createdAt DESC');
    return res.map((e) => Lead.fromMap(e)).toList();
  }

  Future<int> updateLead(Lead lead) async {
    final database = await db;
    return await database.update('leads', lead.toMap(),
        where: 'id = ?', whereArgs: [lead.id]);
  }

  Future<int> deleteLead(int id) async {
    final database = await db;
    return await database.delete('leads', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Lead>> searchLeadsByName(String q) async {
    final database = await db;
    final res = await database.query('leads',
        where: 'name LIKE ?', whereArgs: ['%$q%'], orderBy: 'createdAt DESC');
    return res.map((e) => Lead.fromMap(e)).toList();
  }

  Future close() async {
    final database = await db;
    database.close();
  }
}
