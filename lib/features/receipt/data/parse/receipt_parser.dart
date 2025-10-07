import 'package:collection/collection.dart';
import '../../domain/entities/receipt.dart';

class ReceiptParser {
  static final _totalRegex = RegExp(
    r'(TOTAL(?:\s*A\s*PAGAR)?|IMPORTE|TOTAL\s*USD|TOTAL\s*\$)\s*[:\-]?\s*\$?\s*([\d]+[.,]\d{2})',
    caseSensitive: false,
  );

  static final _dateRegex = RegExp(
    r'(\d{2}[\/\-\s\.]\d{2}[\/\-\s\.]\d{2,4})|(\d{4}[\/\-\s\.]\d{2}[\/\-\s\.]\d{2})',
  );

  static final _itemRegexes = <RegExp>[
    RegExp(r'^\s*(\d+)\s+([A-Za-zÁÉÍÓÚÜÑ0-9 \-\.]+?)\s+\$?\s*([\d]+[.,]\d{2})\s*$',
        caseSensitive: false),
    RegExp(r'^\s*([A-Za-zÁÉÍÓÚÜÑ0-9 \-\.]+?)\s+(\d+)\s*x\s*\$?\s*([\d]+[.,]\d{2})\s*=\s*\$?\s*([\d]+[.,]\d{2})\s*$',
        caseSensitive: false),
  ];

  Receipt parse(String raw) {
    final lines = raw
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final merchant = lines.firstWhere(
      (l) => !l.toUpperCase().contains('TOTAL') && RegExp(r'[A-Za-zÁÉÍÓÚÜÑ]').hasMatch(l),
      orElse: () => 'Comercio',
    );

    DateTime? date;
    final dateLine = lines.firstWhereOrNull((l) => _dateRegex.hasMatch(l));
    if (dateLine != null) {
      date = _tryParseDate(_dateRegex.firstMatch(dateLine)?.group(0));
    }

    double? total;
    final totalLine = lines.firstWhereOrNull((l) => _totalRegex.hasMatch(l));
    if (totalLine != null) {
      final m = _totalRegex.firstMatch(totalLine);
      final s = m?.group(2)?.replaceAll(',', '.');
      total = double.tryParse(s ?? '');
    }

    final items = <ReceiptItem>[];
    for (final l in lines) {
      for (final rx in _itemRegexes) {
        final m = rx.firstMatch(l);
        if (m != null) {
          if (rx == _itemRegexes[0]) {
            final qty = int.tryParse(m.group(1)!) ?? 1;
            final name = m.group(2)!.trim();
            final price = double.tryParse(m.group(3)!.replaceAll(',', '.')) ?? 0.0;
            items.add(ReceiptItem(
              name: name,
              quantity: qty,
              unitPrice: price,
              lineTotal: qty * price,
            ));
          } else {
            final name = m.group(1)!.trim();
            final qty = int.tryParse(m.group(2)!) ?? 1;
            final unit = double.tryParse(m.group(3)!.replaceAll(',', '.')) ?? 0.0;
            final lineTotal = double.tryParse(m.group(4)!.replaceAll(',', '.')) ?? (qty * unit);
            items.add(ReceiptItem(
              name: name,
              quantity: qty,
              unitPrice: unit,
              lineTotal: lineTotal,
            ));
          }
          break;
        }
      }
    }

    return Receipt(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      merchant: merchant,
      date: date,
      total: total ?? (items.isEmpty ? null : items.fold(0.0, (a, b) => a ?? 0 + b.lineTotal)),
      rawText: raw,
      items: items,
    );
  }

  DateTime? _tryParseDate(String? s) {
    if (s == null) return null;
    final n = s.replaceAll('.', '-').replaceAll('/', '-').replaceAll(' ', '-');

    for (final parser in [_parseYMD, _parseDMY, _parseMDY]) {
      final d = parser(n);
      if (d != null) return d;
    }
    return null;
  }

  DateTime? _parseYMD(String n) {
    final r = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');
    final m = r.firstMatch(n);
    if (m == null) return null;
    return DateTime.tryParse('${m.group(1)}-${m.group(2)}-${m.group(3)}');
    }

  DateTime? _parseDMY(String n) {
    final r = RegExp(r'^(\d{2})-(\d{2})-(\d{2,4})$');
    final m = r.firstMatch(n);
    if (m == null) return null;
    final d = int.parse(m.group(1)!);
    final mo = int.parse(m.group(2)!);
    final y = int.parse(m.group(3)!);
    final year = y < 100 ? 2000 + y : y;
    return DateTime.tryParse('$year-${_two(mo)}-${_two(d)}');
  }

  DateTime? _parseMDY(String n) {
    final r = RegExp(r'^(\d{2})-(\d{2})-(\d{2,4})$');
    final m = r.firstMatch(n);
    if (m == null) return null;
    final mo = int.parse(m.group(1)!);
    final d = int.parse(m.group(2)!);
    final y = int.parse(m.group(3)!);
    if (mo > 12 || d > 31) return null;
    final year = y < 100 ? 2000 + y : y;
    return DateTime.tryParse('$year-${_two(mo)}-${_two(d)}');
  }

  String _two(int v) => v.toString().padLeft(2, '0');
}
