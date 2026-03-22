import 'package:flutter/material.dart';
import 'package:flutter_body_health_calculator_app/Views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(
    //คลาสที่เรียกใช้ widget หลักของแอปพลิเคชัน
    FlutterBoyHealthCalcultorApp(),
  );
}

//-------------
class FlutterBoyHealthCalcultorApp extends StatefulWidget {
  const FlutterBoyHealthCalcultorApp({super.key});

  @override
  State<FlutterBoyHealthCalcultorApp> createState() => _FlutterBoyHealthCalcultorAppState();
}

class _FlutterBoyHealthCalcultorAppState extends State<FlutterBoyHealthCalcultorApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
        )
      ),
    );
  }
}