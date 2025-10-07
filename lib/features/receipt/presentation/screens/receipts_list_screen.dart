import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/receipt.dart';
import '../providers/receipts_controller.dart';

class ReceiptsListScreen extends ConsumerWidget {
  const ReceiptsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final receipts = [...ref.watch(receiptsControllerProvider)];
    receipts.sort((a, b) {
      final ad = a.date ?? DateTime.fromMillisecondsSinceEpoch(0);
      final bd = b.date ?? DateTime.fromMillisecondsSinceEpoch(0);
      return bd.compareTo(ad);
    });

    final now = DateTime.now();
    bool isSameDay(DateTime a, DateTime b) =>
        a.year == b.year && a.month == b.month && a.day == b.day;

    final today = receipts.where((r) => r.date != null && isSameDay(r.date!, now)).toList();
    final yesterdayDate = now.subtract(const Duration(days: 1));
    final yesterday =
        receipts.where((r) => r.date != null && isSameDay(r.date!, yesterdayDate)).toList();
    final others = receipts.where((r) {
                                        final d = r.date;
                                        if (d == null) return false;
                                        return !isSameDay(d, now) && !isSameDay(d, yesterdayDate);
                                      }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _Header(onSearch: () async {
              final id = await showSearch<String?>(
                context: context,
                delegate: _ReceiptSearchDelegate(receipts),
              );
              if (id != null && context.mounted) {
                context.pushNamed('receipt', pathParameters: {'id': id});
              }
            }, onFilter: () {
              _showFilterSheet(context);
            })),
            if (today.isNotEmpty) ...[
              const SliverToBoxAdapter(child: _SectionLabel('Hoy')),
              SliverList.builder(
                itemCount: today.length,
                itemBuilder: (c, i) => _ReceiptCard(
                  receipt: today[i],
                  onTap: () => context.pushNamed('receipt', pathParameters: {'id': today[i].id}),
                ),
              ),
            ],
            if (yesterday.isNotEmpty) ...[
              const SliverToBoxAdapter(child: _SectionLabel('Ayer')),
              SliverList.builder(
                itemCount: yesterday.length,
                itemBuilder: (c, i) => _ReceiptCard(
                  receipt: yesterday[i],
                  onTap: () => context.pushNamed('receipt', pathParameters: {'id': yesterday[i].id}),
                ),
              ),
            ],
            if (others.isNotEmpty) ...[
              const SliverToBoxAdapter(child: _SectionLabel('Otros')),
              SliverList.builder(
                itemCount: others.length,
                itemBuilder: (c, i) => _ReceiptCard(
                  receipt: others[i],
                  onTap: () => context.pushNamed('receipt', pathParameters: {'id': others[i].id}),
                ),
              ),
            ],
            // Opcional: placeholder “Procesando ticket…” para recibos sin total (IA/parse en curso)
            if (receipts.any((r) => r.total == null))
              const SliverToBoxAdapter(child: _ProcessingCard()),
            const SliverToBoxAdapter(child: SizedBox(height: 120)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF635BFF),
        onPressed: () async {
          final id = await context.pushNamed<String>('scan');
          if (id != null && id.isNotEmpty && context.mounted) {
            context.pushNamed('receipt', pathParameters: {'id': id});
          }
        },
        icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
        label: const Text('Escanear', style: TextStyle(color: Colors.white)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: _BottomNav(currentIndex: 0, onTap: (i) {
        if (i == 0) return;
        // Rutas opcionales si las tienes definidas:
        // 1: Reportes, 2: Presupuesto, 3: Ajustes
        const routes = ['reports', 'budget', 'settings'];
        final name = routes[i - 1];
        // Si aún no existen, muestra un aviso:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Navegación a $name (por implementar)')),
        );
        // context.goNamed(name);
      }),
    );
  }

  static void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Filtrar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: const [
                _FilterChip(label: 'Hoy'),
                _FilterChip(label: 'Ayer'),
                _FilterChip(label: 'Última semana'),
                _FilterChip(label: 'Con IA'),
                _FilterChip(label: 'Sin total'),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Aplicar'),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onFilter;
  final VoidCallback onSearch;
  const _Header({required this.onFilter, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título + ícono buscar
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Mis Tickets',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.search, size: 24),
                onPressed: onSearch,
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Botón Filtrar
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: onFilter,
              icon: const Icon(Icons.filter_list, color: Color(0xFF635BFF)),
              label: const Text('Filtrar', style: TextStyle(color: Color(0xFF635BFF))),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF635BFF),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey.shade700,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _ReceiptCard extends StatelessWidget {
  final Receipt receipt;
  final VoidCallback onTap;
  const _ReceiptCard({required this.receipt, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final muted = receipt.total == null;
    final iconData = _pickIcon(receipt.merchant);
    final color = _pickSoftColor(receipt.merchant);
    final now = DateTime.now();
    final timeLabel = _relativeTime(receipt.date, now);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: InkWell(
        onTap: muted ? null : onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: muted ? Colors.grey.shade100 : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Leading avatar
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.18),
                  shape: BoxShape.circle,
                ),
                child: Icon(iconData, color: color, size: 26),
              ),
              const SizedBox(width: 14),
              // Middle text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      muted ? 'Error procesando ticket…' : receipt.merchant,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: muted ? Colors.grey.shade500 : const Color(0xFF0F172A),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      muted ? 'Justo ahora' : timeLabel,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Right summary
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    receipt.total != null ? _money(receipt.total!) : '\$—',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: muted ? Colors.grey.shade400 : const Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${receipt.items.length} ${receipt.items.length == 1 ? "item" : "items"}',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _money(double v) => '\$${v.toStringAsFixed(2)}';

  static String _relativeTime(DateTime? d, DateTime now) {
    if (d == null) return '—';
    final diff = now.difference(d);
    if (diff.inDays == 0) {
      if (diff.inHours >= 1) return 'Hace ${diff.inHours} ${diff.inHours == 1 ? "hora" : "horas"}';
      if (diff.inMinutes >= 1) return 'Hace ${diff.inMinutes} ${diff.inMinutes == 1 ? "min" : "mins"}';
      return 'Justo ahora';
    } else if (diff.inDays == 1) {
      final hh = d.hour.toString().padLeft(2, '0');
      final mm = d.minute.toString().padLeft(2, '0');
      return 'Ayer, $hh:$mm';
    } else {
      return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
    }
  }

  static IconData _pickIcon(String merchant) {
    final m = merchant.toLowerCase();
    if (m.contains('super') || m.contains('market')) return Icons.store_rounded;
    if (m.contains('cafe') || m.contains('cafeter') || m.contains('rest')) return Icons.restaurant_rounded;
    if (m.contains('gas') || m.contains('fuel')) return Icons.local_gas_station_rounded;
    return Icons.receipt_long_rounded;
  }

  static Color _pickSoftColor(String merchant) {
    final hash = merchant.hashCode;
    final palette = <Color>[
      const Color(0xFFEF4444), // rojo
      const Color(0xFF3B82F6), // azul
      const Color(0xFF22C55E), // verde
      const Color(0xFFF59E0B), // ámbar
      const Color(0xFF8B5CF6), // violeta
      const Color(0xFF06B6D4), // cian
      const Color(0xFFE11D48), // rose
    ];
    return palette[hash.abs() % palette.length];
  }
}

class _ProcessingCard extends StatelessWidget {
  const _ProcessingCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.receipt_long_rounded, color: Colors.grey.shade500, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Procesando ticket…',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.grey.shade500,
                      )),
                  const SizedBox(height: 4),
                  Text('Justo ahora', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('\$—', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.grey.shade400)),
                const SizedBox(height: 4),
                Text('—', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  const _FilterChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      selected: false,
      showCheckmark: false,
      onSelected: (_) {},
      label: Text(label),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      elevation: 0,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Tickets'),
        NavigationDestination(icon: Icon(Icons.bar_chart_outlined), selectedIcon: Icon(Icons.bar_chart_rounded), label: 'Reportes'),
        NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), selectedIcon: Icon(Icons.account_balance_wallet_rounded), label: 'Presupuesto'),
        NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Ajustes'),
      ],
    );
  }
}

/// ---------- Búsqueda sencilla ----------
class _ReceiptSearchDelegate extends SearchDelegate<String?> {
  final List<Receipt> receipts;
  _ReceiptSearchDelegate(this.receipts) : super(searchFieldLabel: 'Buscar tickets');

  @override
  List<Widget>? buildActions(BuildContext context) => [
        IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
      ];

  @override
  Widget? buildLeading(BuildContext context) =>
      IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));

  @override
  Widget buildResults(BuildContext context) => _buildList(context);
  @override
  Widget buildSuggestions(BuildContext context) => _buildList(context);

  Widget _buildList(BuildContext context) {
    final q = query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? receipts
        : receipts.where((r) => r.merchant.toLowerCase().contains(q)).toList();

    if (filtered.isEmpty) {
      return Center(
        child: Text('Sin resultados', style: TextStyle(color: Colors.grey.shade600)),
      );
    }

    return ListView.separated(
      itemCount: filtered.length,
      separatorBuilder: (_, __) => const Divider(height: 0),
      itemBuilder: (context, i) {
        final r = filtered[i];
        return ListTile(
          leading: const Icon(Icons.store_mall_directory_rounded),
          title: Text(r.merchant),
          subtitle: Text('${r.items.length} ${r.items.length == 1 ? "item" : "items"}'),
          trailing: Text(r.total != null ? '\$${r.total!.toStringAsFixed(2)}' : '\$—'),
          onTap: () => close(context, r.id),
        );
      },
    );
  }
}
