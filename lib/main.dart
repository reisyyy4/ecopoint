import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth/welcome_screen.dart';
import 'home/home_screen.dart';
import 'models/user_model.dart';

Future<void> main() async {
  // 1. Wajib ada agar bisa akses Shared Preferences sebelum aplikasi jalan
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Cek Data di Memori HP
  final prefs = await SharedPreferences.getInstance();
  final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
  final String? userDataString = prefs.getString('userData');

  Widget initialScreen = const WelcomeScreen();

  // 3. Logika Penentuan Halaman Awal
  if (isLoggedIn && userDataString != null) {
    try {
      // Jika ada data user tersimpan, ubah balik jadi object User
      final userMap = jsonDecode(userDataString);
      final user = User.fromJson(userMap);
      initialScreen = HomeScreen(user: user);
    } catch (e) {
      // Jika data rusak, paksa ke Welcome
      initialScreen = const WelcomeScreen();
    }
  }

  runApp(MyApp(initialScreen: initialScreen));
}

class MyApp extends StatelessWidget {
  final Widget initialScreen;

  const MyApp({super.key, required this.initialScreen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoPoin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: initialScreen, // Halaman awal dinamis (Home / Welcome)
    );
  }
}