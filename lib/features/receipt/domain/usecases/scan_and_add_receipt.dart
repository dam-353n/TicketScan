import 'dart:io';
import '../entities/receipt.dart';
import '../repositories/receipt_repository.dart';
import '../../data/ocr/ocr_service.dart';
import '../../data/parse/receipt_parser.dart';
import '../../data/ai/receipt_ai_service.dart';
import '../../data/ai/receipt_ai_mapper.dart';

class ScanAndAddReceipt {
  final ReceiptRepository repo;
  final OcrService ocr;
  final ReceiptParser parser;
  final ReceiptAiService ai; // Servicio de IA

  ScanAndAddReceipt({
    required this.repo,
    required this.ocr,
    required this.parser,
    required this.ai,
  });

  /// Extrae texto, pide estructuración a la IA, y guarda. Si IA falla, usa regex.
  Future<Receipt> call(File image) async {
    final text = await ocr.extractText(image);
    try {
      final aiJson = await ai.extract(text);
      final receipt = ReceiptAiMapper.fromJson(aiJson, rawText: text);
      repo.add(receipt);
      return receipt;
    } catch (_) {
      // Fallback robusto
      final receipt = parser.parse(text);
      repo.add(receipt);
      return receipt;
    }
  }
}
