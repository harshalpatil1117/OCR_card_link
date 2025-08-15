import 'package:cardlink_app/screen/card_scan_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyAZ7jyduZZnZVf22uqI4XpO4720oxBDwGk",
      appId: "1:172015143567:android:2b83f9348ec0084f01fefa",
      messagingSenderId: "172015143567",
      projectId: "card-link-app",
      // databaseURL: "https://card-link-app-default-rtdb.firebaseio.com",
    ),
  );
  runApp(const ProviderScope(child: CardLinkApp()));
}

class CardLinkApp extends StatelessWidget {
  const CardLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CardLink',
      debugShowCheckedModeBanner: false,
      home: const CardScanScreen(),
    );
  }
}
