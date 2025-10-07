import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class OcrService {
  final TextRecognizer _recognizer =
      TextRecognizer(script: TextRecognitionScript.latin);

  Future<String> extractText(File imageFile) async {
    final input = InputImage.fromFile(imageFile);
    final result = await _recognizer.processImage(input);
    final buf = StringBuffer();
    for (final block in result.blocks) {
      for (final line in block.lines) {
        buf.writeln(line.text);
      }
    }
    return buf.toString();
  }

  Future<void> dispose() async {
    await _recognizer.close();
  }
}
