import '../entities/receipt.dart';
import '../repositories/receipt_repository.dart';

class GetReceipts {
  final ReceiptRepository repo;
  GetReceipts(this.repo);
  List<Receipt> call() => repo.getAll();
}
