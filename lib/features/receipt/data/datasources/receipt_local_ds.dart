import '../../domain/entities/receipt.dart';

class ReceiptLocalDataSource {
  final _db = <Receipt>[];

  List<Receipt> getAll() => List.unmodifiable(_db);

  void add(Receipt r) => _db.add(r);

  Receipt? getById(String id) {
    for (final r in _db) {
      if (r.id == id) return r;
    }
    return null;
  }
}
