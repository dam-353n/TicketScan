import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/receipts_controller.dart';
import '../widgets/receipt_item_row.dart';
import '../../domain/entities/receipt.dart';

class ReceiptDetailScreen extends ConsumerWidget {
  final String id;
  const ReceiptDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final receipt =
        ref.read(receiptsControllerProvider.notifier).receiptById(id);

    if (receipt == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalle de Ticket')),
        body: const Center(child: Text('Ticket no encontrado')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF6F2FF), // lila muy claro
      appBar: AppBar(
        title: const Text('Detalle de Ticket'),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _InfoCard(receipt: receipt),
          const SizedBox(height: 16),
          _ItemsCard(receipt: receipt),
          const SizedBox(height: 16),
          _OcrDebugCard(text: receipt.rawText),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.receipt});
  final Receipt receipt;

  @override
  Widget build(BuildContext context) {
    final accent = const Color(0xFF635BFF);
    final dateStr = _formatDate(receipt.date);

    return _Surface(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Título + fecha
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Comercio',
                  style: TextStyle(
                    color: accent,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  'Fecha: $dateStr',
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Nombre
            _kv(
              'Nombre:',
              receipt.merchant.isEmpty ? '—' : receipt.merchant,
            ),
            const SizedBox(height: 8),
            // Dirección (si tu entidad no la tiene, mostramos —)
            _kv('Dirección:', '—'),
            const SizedBox(height: 12),
            const Divider(height: 24),
            // Total
            Row(
              children: [
                const Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  receipt.total != null ? _money(receipt.total!) : '\$—',
                  style: TextStyle(
                    color: accent,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _kv(String k, String v) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          k,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            v,
            style: const TextStyle(color: Colors.black87),
          ),
        ),
      ],
    );
  }
}

class _ItemsCard extends StatelessWidget {
  const _ItemsCard({required this.receipt});
  final Receipt receipt;

  @override
  Widget build(BuildContext context) {
    final headerStyle = TextStyle(
      fontWeight: FontWeight.w700,
      color: Colors.grey.shade700,
    );

    return _Surface(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Ítems',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            // Header tabla
            Row(
              children: [
                Expanded(flex: 5, child: Text('Producto', style: headerStyle)),
                Expanded(flex: 2, child: Text('Cant.', style: headerStyle)),
                Expanded(flex: 3, child: Text('P. Unit', style: headerStyle)),
                Expanded(flex: 3, child: Text('Subtotal', style: headerStyle)),
              ],
            ),
            const Divider(height: 16),
            // Filas
            ...receipt.items.map((i) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      children: [
                        Expanded(flex: 5, child: Text(i.name)),
                        Expanded(flex: 2, child: Text('${i.quantity}')),
                        Expanded(
                            flex: 3,
                            child: Text(_money(i.unitPrice),
                                textAlign: TextAlign.left)),
                        Expanded(
                            flex: 3,
                            child: Text(_money(i.lineTotal),
                                textAlign: TextAlign.left)),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _OcrDebugCard extends StatelessWidget {
  const _OcrDebugCard({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return _Surface(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Texto OCR (debug)',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black26),
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: Text(
                text,
                style: const TextStyle(height: 1.35),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tarjeta con sombra y bordes redondeados para imitar el mock
class _Surface extends StatelessWidget {
  final Widget child;
  const _Surface({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

String _money(double v) => '\$${v.toStringAsFixed(2)}';

String _formatDate(DateTime? d) {
  if (d == null) return '—';
  final dd = d.day.toString().padLeft(2, '0');
  final mm = d.month.toString().padLeft(2, '0');
  final yy = d.year.toString();
  return '$dd/$mm/$yy';
}
