import 'dart:io';
import 'package:image_picker/image_picker.dart';

import '../models/contact_model.dart';
import '../services/text_recognition_service.dart';

class ScanRepository {
  final TextRecognitionService _textService = TextRecognitionService();
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    return image != null ? File(image.path) : null;
  }

  Future<File?> takePhoto() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    return photo != null ? File(photo.path) : null;
  }

  Future<Contact> processImage(String imagePath) async {
    final blocks = await _textService.recognizeText(imagePath);
    final allText = blocks.map((b) => b.text).join('\n').trim();

    return Contact(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      rawText: allText.isEmpty ? 'No text detected.' : allText,
    );
  }
}