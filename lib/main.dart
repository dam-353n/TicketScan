import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'config/app_router.dart';

void main() {
  runApp(const ProviderScope(child: ReceiptApp()));
}

class ReceiptApp extends ConsumerWidget {
  const ReceiptApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'Receipt OCR',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF4F46E5)),
      routerConfig: router,
    );
  }
}
