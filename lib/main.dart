import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:path_provider/path_provider.dart';

void main() {
  runApp(const TTSApp());
}

class TTSApp extends StatelessWidget {
  const TTSApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TTS Indonesia',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _textController = TextEditingController(
    text: "Halo, selamat datang. Semoga hari ini harimu lancar dan winstreak terus, amin.",
  );
  final FlutterTts _flutterTts = FlutterTts();

  String _lang = 'id-ID';
  String _gender = 'Wanita';
  String _voiceType = 'Wanita - Soft / Lembut';
  String _emotion = 'Normal';
  String _status = 'Siap';
  bool _isLoading = false;

  final Map<String, List<String>> voiceTypes = {
    'Pria': [
      'Pria - Deep / Berat',
      'Pria - Energetic / Semangat',
      'Pria - Calm / Tenang',
