import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'firebase_db_service.dart';
import 'ocr_controller.dart';
import '../models/contact_model.dart';
import 'image_picker_service.dart';
import 'ocr_services.dart';


// Service Provider
final ocrServiceProvider = Provider<OcrService>((ref) => OcrService());

/// Services
final imagePickerProvider = Provider<ImagePickerService>((_) => ImagePickerService());
// final ocrServiceProvider = Provider<OcrService>((_) => OcrService());

/// Controller (business logic)
final ocrControllerProvider =
StateNotifierProvider<OcrController, AsyncValue<ContactModel?>>(
      (ref) => OcrController(
    ocr: ref.read(ocrServiceProvider),
  ),
);

final firebaseDbServiceProvider = Provider<FirebaseDbService>((ref) {
  return FirebaseDbService();
});

// Provider to fetch all contacts
final allContactsProvider = FutureProvider<List<ContactModel>>((ref) async {
  final db = ref.read(firebaseDbServiceProvider);
  return await db.getAllContacts(); // This should return List<ContactModel>
});