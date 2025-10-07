class ReceiptItem {
  final String name;
  final int quantity;
  final double unitPrice;
  final double lineTotal;

  const ReceiptItem({
    required this.name,
    required this.quantity,
    required this.unitPrice,
    required this.lineTotal,
  });
}

class Receipt {
  final String id;
  final String merchant;
  final DateTime? date;
  final double? total;
  final String rawText;
  final List<ReceiptItem> items;

  const Receipt({
    required this.id,
    required this.merchant,
    required this.date,
    required this.total,
    required this.rawText,
    required this.items,
  });
}
