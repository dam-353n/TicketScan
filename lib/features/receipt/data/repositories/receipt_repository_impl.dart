import '../../domain/entities/receipt.dart';
import '../../domain/repositories/receipt_repository.dart';
import '../datasources/receipt_local_ds.dart';

class ReceiptRepositoryImpl implements ReceiptRepository {
  final ReceiptLocalDataSource local;
  ReceiptRepositoryImpl(this.local);

  @override
  void add(Receipt receipt) => local.add(receipt);

  @override
  List<Receipt> getAll() => local.getAll();

  @override
  Receipt? getById(String id) => local.getById(id);
}
