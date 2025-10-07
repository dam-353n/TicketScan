import '../entities/receipt.dart';
import '../repositories/receipt_repository.dart';

class GetReceiptById {
  final ReceiptRepository repo;
  GetReceiptById(this.repo);
  Receipt? call(String id) => repo.getById(id);
}
