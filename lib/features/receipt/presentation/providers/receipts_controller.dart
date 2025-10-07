import 'dart:io';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/receipt.dart';
import '../../domain/usecases/get_receipts.dart';
import '../../domain/usecases/scan_and_add_receipt.dart';
import '../../domain/usecases/get_receipt_by_id.dart';
import '../../data/datasources/receipt_local_ds.dart';
import '../../data/repositories/receipt_repository_impl.dart';
import '../../data/ocr/ocr_service.dart';
import '../../data/parse/receipt_parser.dart';
import '../../data/ai/receipt_ai_service.dart';

part 'receipts_controller.g.dart';

/// ---------- Inyección de dependencias (providers) ----------
@riverpod
ReceiptLocalDataSource localDs(Ref ref) => ReceiptLocalDataSource();

@riverpod
OcrService ocrService(Ref ref) => OcrService();

@riverpod
ReceiptParser receiptParser(Ref ref) => ReceiptParser();

@riverpod
ReceiptRepositoryImpl receiptRepository(Ref ref) =>
    ReceiptRepositoryImpl(ref.watch(localDsProvider));

@riverpod
GetReceipts getReceipts(Ref ref) =>
    GetReceipts(ref.watch(receiptRepositoryProvider));

@riverpod
GetReceiptById getReceiptById(Ref ref) =>
    GetReceiptById(ref.watch(receiptRepositoryProvider));

@riverpod
Dio httpClient(Ref ref) => Dio(BaseOptions(
  connectTimeout: const Duration(seconds: 20),
  receiveTimeout: const Duration(seconds: 30),
));

@riverpod
String aiBaseUrl(Ref ref) =>
    const String.fromEnvironment('AI_BASE_URL', defaultValue: 'https://d17385cd2cdd.ngrok-free.app'); // emulador

@riverpod
ReceiptAiService receiptAiService(Ref ref) =>
    ReceiptAiService.backend(
      ref.watch(httpClientProvider),
      ref.watch(aiBaseUrlProvider),
    );


@riverpod
ScanAndAddReceipt scanAndAddReceipt(Ref ref) =>
    ScanAndAddReceipt(
      repo: ref.watch(receiptRepositoryProvider),
      ocr: ref.watch(ocrServiceProvider),
      parser: ref.watch(receiptParserProvider),
      ai: ref.watch(receiptAiServiceProvider),
    );

/// ---------- Controller (estado de UI) ----------
/// Usamos Notifier<List<Receipt>> para lista reactiva.
/// build() provee el estado inicial (lista en memoria).
@riverpod
class ReceiptsController extends _$ReceiptsController {
  @override
  List<Receipt> build() {
    final get = ref.watch(getReceiptsProvider);
    // Registrar limpieza cuando el provider se elimine.
    ref.onDispose(() {
      // Cerrar OCR si se desea
      ref.read(ocrServiceProvider).dispose();
    });

    return get();
  }

  Future<String> scanAndAdd(File image) async {
    final usecase = ref.read(scanAndAddReceiptProvider);
    final added = await usecase.call(image);
    state = [...state, added];
    return added.id;
  }

  Receipt? receiptById(String id) {
    final getById = ref.read(getReceiptByIdProvider);
    return getById(id);
  }

  // Lifecycle cleanup is handled with ref.onDispose in build().
}
