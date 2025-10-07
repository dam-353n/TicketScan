import 'package:flutter/material.dart';
import '../../../receipt/domain/entities/receipt.dart';

class ReceiptItemRow extends StatelessWidget {
  final ReceiptItem item;
  const ReceiptItemRow({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 5, child: Text(item.name)),
        Expanded(flex: 2, child: Text('${item.quantity}')),
        Expanded(flex: 3, child: Text('\$${item.unitPrice.toStringAsFixed(2)}')),
        Expanded(flex: 3, child: Text('\$${item.lineTotal.toStringAsFixed(2)}')),
      ],
    );
  }
}

