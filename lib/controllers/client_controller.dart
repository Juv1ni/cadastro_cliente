import 'package:flutter/foundation.dart';
import '../models/client_model.dart';
import '../services/db_service.dart';

class ClientController extends ChangeNotifier {
  final DbService _db = DbService();

  bool loading = false;
  String? error;
  List<ClientModel> items = [];
  String _lastQuery = '';

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      items = await _db.getAllClients();
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> search(String query) async {
    _lastQuery = query;
    loading = true;
    error = null;
    notifyListeners();
    try {
      if (query.trim().isEmpty) {
        items = await _db.getAllClients();
      } else {
        items = await _db.searchClients(query);
      }
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> add(ClientModel c) async {
    await _db.insertClient(c);
    await search(_lastQuery);
  }

  Future<void> update(ClientModel c) async {
    await _db.updateClient(c);
    await search(_lastQuery);
  }

  Future<void> remove(int id) async {
    await _db.deleteClient(id);
    await search(_lastQuery);
  }
}
