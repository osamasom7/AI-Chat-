                                     
                                     //osama saeed 2024-06-01//

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bindings/chat_binding.dart';
import 'views/chat_screen.dart';
import 'views/settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'AI Chat App',
      debugShowCheckedModeBanner: false,
      
      // Theme Configuration
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.cairoTextTheme(ThemeData.light().textTheme),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
          brightness: Brightness.dark,
        ),
        textTheme: GoogleFonts.cairoTextTheme(ThemeData.dark().textTheme),
      ),
      themeMode: ThemeMode.system, // Supports system theme setting

      // Routing and Bindings
      initialRoute: '/',
      getPages: [
        GetPage(
          name: '/',
          page: () => const ChatScreen(),
          binding: ChatBinding(),
        ),
        GetPage(
          name: '/settings',
          page: () => const SettingsScreen(),
        ),
      ],
    );
  }
}
