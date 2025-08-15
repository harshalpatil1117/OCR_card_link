import 'package:firebase_database/firebase_database.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../models/contact_model.dart';

class FirebaseDbService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  Future<void> saveContact(String userName, ContactModel contact) async {
    try {
      // Check internet connectivity first
      final connectivity = await Connectivity().checkConnectivity();
      if (connectivity == ConnectivityResult.none) {
        throw Exception("No internet connection. Please try again later.");
      }

      // Save under userName node
      await _db.child("scanned_cards").child(userName).push().set({
        'name': contact.name,
        'company': contact.company,
        'designation': contact.designation,
        'phone': contact.phone,
        'email': contact.email,
        'website': contact.website,
        'address': contact.address,
        'linkedin': contact.linkedin,
        'timestamp': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      // Log & rethrow for UI to handle
      print("Error saving contact to Firebase: $e");
      throw Exception("Failed to save data: $e");
    }
  }

  Future<List<ContactModel>> getAllContacts() async {
    try {
      final connectivity = await Connectivity().checkConnectivity();
      if (connectivity == ConnectivityResult.none) {
        throw Exception("No internet connection. Please try again later.");
      }

      final snapshot = await _db.child("scanned_cards").get();

      if (!snapshot.exists) return [];

      List<ContactModel> contacts = [];

      for (final userNode in snapshot.children) {
        for (final contactNode in userNode.children) {
          final value = contactNode.value;
          if (value is Map) {
            contacts.add(
              ContactModel.fromMap(
                Map<String, dynamic>.from(value as Map),
              ),
            );
          }
        }
      }

      return contacts;
    } catch (e) {
      print("Error fetching contacts: $e");
      return [];
    }
  }


}
