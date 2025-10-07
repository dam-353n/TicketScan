// receipt_ai_mapper.dart
import '../../domain/entities/receipt.dart';

class ReceiptAiMapper {
  static Receipt fromJson(Map<String, dynamic> json, {required String rawText}) {
    final itemsJson = (json['items'] as List?) ?? const [];
    final items = itemsJson.map((e) {
      final m = Map<String, dynamic>.from(e as Map);
      final qty = _asInt(m['quantity'], fallback: 1);
      final unit = _asDouble(m['unit_price'], fallback: 0);
      final line = _asDouble(m['line_total'], fallback: unit ?? 0 * qty.toDouble());
      return ReceiptItem(
        name: (m['name'] ?? '').toString().trim(),
        quantity: qty,
        unitPrice: unit ?? 0.0,
        lineTotal: line ?? 0.0,
      );
    }).toList();

    final dateStr = (json['date'] as String?)?.trim();
    final total = _asDouble(json['total']);
    return Receipt(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      merchant: (json['merchant'] ?? 'Comercio').toString().trim(),
      date: (dateStr?.isNotEmpty ?? false) ? DateTime.tryParse(dateStr!) : null,
      total: total ?? (items.isEmpty ? null : items.fold(0.0, (a, b) => a ?? 0.0 + b.lineTotal)),
      rawText: rawText,
      items: items,
    );
  }

  static int _asInt(dynamic v, {int fallback = 0}) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    return int.tryParse(v?.toString() ?? '') ?? fallback;
    }

  static double? _asDouble(dynamic v, {double? fallback}) {
    if (v == null) return fallback;
    if (v is num) return v.toDouble();
    final s = v.toString().replaceAll(',', '.');
    return double.tryParse(s) ?? fallback;
  }
}
