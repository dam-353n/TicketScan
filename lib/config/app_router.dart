

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/receipt/presentation/screens.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/receipts',
    routes: [
      GoRoute(
        path: '/receipts',
        name: 'receipts',
        builder: (context, state) => const ReceiptsListScreen(),
        routes: [
          GoRoute(
        path: '/receipt/:id',
        name: 'receipt',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ReceiptDetailScreen(id: id);
        },
      ),
        ]
      ),
      GoRoute(
        path: '/scan',
        name: 'scan',
        builder: (context, state) => const ScanScreen(),
      ),
      
    ],
  );
});
