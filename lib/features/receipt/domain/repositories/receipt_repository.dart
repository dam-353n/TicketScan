import '../entities/receipt.dart';

abstract class ReceiptRepository {
  List<Receipt> getAll();
  void add(Receipt receipt);
  Receipt? getById(String id);
}
