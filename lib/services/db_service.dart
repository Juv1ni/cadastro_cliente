import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/client_model.dart';

class DbService {
  static final DbService _instance = DbService._internal();
  factory DbService() => _instance;
  DbService._internal();

  Database? _db;

  Future<Database> get db async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), 'clients_ctech.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE clients(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            phone TEXT NOT NULL,
            address TEXT,
            notes TEXT,
            createdAt INTEGER NOT NULL
          )
        ''');
        await database.execute(
          'CREATE INDEX idx_clients_name ON clients(name)',
        );
      },
    );
  }

  Future<int> insertClient(ClientModel c) async {
    final database = await db;
    return database.insert('clients', c.toMap());
  }

  Future<int> updateClient(ClientModel c) async {
    final database = await db;
    return database.update(
      'clients',
      c.toMap(),
      where: 'id = ?',
      whereArgs: [c.id],
    );
  }

  Future<int> deleteClient(int id) async {
    final database = await db;
    return database.delete('clients', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<ClientModel>> getAllClients() async {
    final database = await db;
    final rows = await database.query(
      'clients',
      orderBy: 'name COLLATE NOCASE ASC',
    );
    return rows.map(ClientModel.fromMap).toList();
  }

  Future<List<ClientModel>> searchClients(String q) async {
    final database = await db;
    final query = '%${q.trim()}%';
    final rows = await database.query(
      'clients',
      where: 'name LIKE ? OR phone LIKE ?',
      whereArgs: [query, query],
      orderBy: 'name COLLATE NOCASE ASC',
    );
    return rows.map(ClientModel.fromMap).toList();
  }
}
