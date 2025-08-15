import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../models/contact_model.dart';
import 'ocr_services.dart';


class OcrController extends StateNotifier<AsyncValue<ContactModel?>> {
  final OcrService ocr;

  OcrController({required this.ocr}) : super(const AsyncValue.data(null));

  Future<ContactModel> runOcr(File file) async {

    try {
      state = const AsyncValue.loading();
      final hasInternet = await checkInternetConnectivity();
      if (!hasInternet) {
        throw "No internet connection. Please check your network.";
      }
      final data = await ocr.extract(file);
      state = AsyncValue.data(data);
      return data;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  void reset() => state = const AsyncValue.data(null);
}

Future<bool> checkInternetConnectivity() async {
  try {
    final result = await Connectivity().checkConnectivity();
    if (result == ConnectivityResult.none) return false;

    final test = await http
        .get(Uri.parse("https://www.google.com"))
        .timeout(const Duration(seconds: 3));

    return test.statusCode == 200;
  } catch (_) {
    return false;
  }
}

