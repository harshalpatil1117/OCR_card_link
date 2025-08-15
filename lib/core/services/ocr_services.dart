import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

import '../models/contact_model.dart';
import 'firebase_db_service.dart';

class OcrService {
  final TextRecognizer _recognizer =
  TextRecognizer(script: TextRecognitionScript.latin);

  Future<ContactModel> extract(File image) async {
    final input = InputImage.fromFile(image);
    final text = await _recognizer.processImage(input);

    String name = '';
    String company = '';
    String designation = '';
    String phone = '';
    String email = '';
    String website = '';
    String address = '';
    String linkedin = '';

    // Improved regex patterns
    final phoneReg = RegExp(r'(\+?\d[\d\s\-\(\)]{7,}\d)');
    final emailReg =
    RegExp(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}');
    final urlReg = RegExp(
      r'((https?:\/\/)?(www\.)?[-a-z0-9@:%._\+~#=]{2,256}\.[a-z]{2,10}\b([-a-z0-9@:%_\+.~#?&/=]*))',
      caseSensitive: false,
    );

    final streetKeywords = [
      'st',
      'street',
      'ave',
      'avenue',
      'rd',
      'road',
      'blvd',
      'lane',
      'dr',
      'drive',
      'parkway',
      'pkwy'
    ];

    final designationHints = [
      'ceo',
      'cto',
      'cmo',
      'coo',
      'founder',
      'manager',
      'director',
      'lead',
      'head',
      'developer',
      'engineer',
      'designer',
      'consultant',
      'specialist',
      'agent'
    ];

    // Flatten lines
    final lines = <String>[];
    for (final block in text.blocks) {
      for (final line in block.lines) {
        final l = line.text.trim();
        if (l.isNotEmpty) lines.add(l);
      }
    }

    for (int i = 0; i < lines.length; i++) {
      final l = lines[i];

      // Email
      if (email.isEmpty) {
        final m = emailReg.firstMatch(l);
        if (m != null) {
          email = m.group(0)!;
          print('email $email');
        }
      }

      // Phone
      if (phone.isEmpty) {
        final m = phoneReg.firstMatch(l);
        if (m != null) {
          phone = m.group(0)!.replaceAll(RegExp(r'\s+'), ' ').trim();
          print('phone $phone');
        }
      }

      // Website
      if (website.isEmpty) {
        final m = urlReg.firstMatch(l);
        if (m != null) {
          website = m.group(0)!;
          if (!website.toLowerCase().startsWith('http')) {
            website = 'https://$website';
          }
        }
      }

      // Name detection (same as your logic)
      if (name.isEmpty) {
        final looksLikeName =
        RegExp(r'^[A-Z][a-z]+(\s[A-Z][a-z]+){0,2}$');
        if (looksLikeName.hasMatch(l) &&
            !emailReg.hasMatch(l) &&
            !phoneReg.hasMatch(l)) {
          name = l;
        }
      }

      // Designation
      if (designation.isEmpty &&
          (designationHints.any((d) => l.toLowerCase().contains(d)) ||
              (name.isNotEmpty &&
                  i > 0 &&
                  lines[i - 1] == name))) {
        designation = l;
      }

      // Company detection (uppercase words, but avoid false positives)
      if (company.isEmpty &&
          l.length > 2 &&
          l == l.toUpperCase() &&
          !emailReg.hasMatch(l) &&
          !l.contains(RegExp(r'\d')) &&
          !['GSTIN', 'PIN', 'TEL', 'FAX'].contains(l)) {
        company = l;
      }
    }

    // Address detection
    final addressCandidates = lines.where((l) {
      final lower = l.toLowerCase();
      return l.contains(RegExp(r'\d')) &&
          (streetKeywords.any((k) => lower.contains(k)) ||
              l.contains(',')) &&
          !emailReg.hasMatch(l) &&
          !phoneReg.hasMatch(l);
    }).toList();
    if (addressCandidates.isNotEmpty) {
      address = addressCandidates.join(', ');
    }

    // Fallback: Company from email domain
    if (company.isEmpty && email.isNotEmpty) {
      final domain = email.split('@').last.split('.').first;
      if (domain.isNotEmpty) {
        company = domain.toUpperCase();
      }
    }

    // Fallback: Company from website
    if (company.isEmpty && website.isNotEmpty) {
      final clean = website
          .replaceAll(RegExp(r'https?:\/\/(www\.)?'), '')
          .split('.')
          .first;
      if (clean.isNotEmpty) {
        company = clean.toUpperCase();
      }
    }

    // LinkedIn link
    if (name.isNotEmpty) {
      final query = Uri.encodeComponent('$name $company');
      linkedin =
      'https://www.linkedin.com/search/results/people/?keywords=$query';
    }

    // Save in Firebase
    final firebaseDb = FirebaseDbService();
    await firebaseDb.saveContact(
      name,
      ContactModel(
        name: name,
        company: company,
        designation: designation,
        phone: phone,
        email: email,
        website: website,
        address: address,
        linkedin: linkedin,
      ),
    );

    return ContactModel(
      name: name,
      company: company,
      designation: designation,
      phone: phone,
      email: email,
      website: website,
      address: address,
      linkedin: linkedin,
    );
  }

  void dispose() => _recognizer.close();
}
