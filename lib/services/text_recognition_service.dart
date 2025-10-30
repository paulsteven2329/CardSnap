import 'dart:ui';

import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class RecognizedBlock {
  final String text;
  final Rect boundingBox;
  final double fontSize; // Approximate
  final int lineIndex;

  RecognizedBlock({
    required this.text,
    required this.boundingBox,
    required this.fontSize,
    required this.lineIndex,
  });
}

class TextRecognitionService {
  final TextRecognizer _textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

  Future<List<RecognizedBlock>> recognizeText(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);
    final recognizedText = await _textRecognizer.processImage(inputImage);

    List<RecognizedBlock> blocks = [];
    int lineIndex = 0;

    for (var block in recognizedText.blocks) {
      for (var line in block.lines) {
        final text = line.text.trim();
        if (text.isEmpty) continue;

        // Estimate font size from bounding box height
        final fontSize = line.boundingBox.height;

        blocks.add(RecognizedBlock(
          text: text,
          boundingBox: line.boundingBox,
          fontSize: fontSize,
          lineIndex: lineIndex++,
        ));
      }
    }

    await _textRecognizer.close();
    return blocks;
  }
}