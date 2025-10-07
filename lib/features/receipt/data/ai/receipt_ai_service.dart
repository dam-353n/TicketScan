
import 'package:dio/dio.dart';

/// Servicio de IA para estructurar texto de OCR de tickets/facturas.
/// - Modo recomendado: via backend (no expones API keys).
/// - Modo prototipo: Gemini directo (usa API key local).
class ReceiptAiService {
  final Dio? _dio;              // para backend opcional
  final String? _baseUrl;       // e.g., http://10.0.2.2:8787

  /// Constructor para usar **backend** (recomendado).
  ReceiptAiService.backend(Dio dio, String baseUrl)
      : _dio = dio,
        _baseUrl = baseUrl;

  Future<Map<String, dynamic>> extract(String rawText) async {
    final resp = await _dio!.post(
      '$_baseUrl/parse-receipt',
      data: {'text': rawText},
      options: Options(headers: {'Content-Type': 'application/json'}),
    );
    if (resp.statusCode == 200 && resp.data is Map) {
      return Map<String, dynamic>.from(resp.data as Map);
    }
    throw Exception('AI parse failed: HTTP ${resp.statusCode}');
  }

}
