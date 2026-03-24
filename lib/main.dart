import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const SoundBoardApp());
}

class SoundBoardApp extends StatelessWidget {
  const SoundBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SoundBoardPage(),
    );
  }
}

class SoundBoardPage extends StatelessWidget {
  const SoundBoardPage({super.key});

  static final AudioPlayer player = AudioPlayer();

  Future<void> playSound(int soundNumber) async {
    await player.stop();
    await player.play(AssetSource('sounds/sound$soundNumber.mp3'));
  }

  Widget buildKey({required Color color, required int noteNumber}) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black, width: 2.5),
        boxShadow: const [
          BoxShadow(
            color: Colors.black,
            offset: Offset(2, 3), // Hard offset shadow
            blurRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => playSound(noteNumber),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEFEF),
      body: Center(
        child: Container(
          width: 280,
          height: 540,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: Colors.black, width: 4),
          ),
          child: Column(
            children: [
              // The Phone "Notch"
              Container(
                width: 70,
                height: 18,
                decoration: const BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              const Text(
                'SOUND BORED',
                style: TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 30),

              Expanded(
                child: GridView.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    buildKey(color: const Color(0xFF6DE944), noteNumber: 1),
                    buildKey(color: const Color(0xFF86E272), noteNumber: 2),
                    buildKey(color: const Color(0xFFA8DE9C), noteNumber: 3),
                    buildKey(color: const Color(0xFFEBC195), noteNumber: 4),
                    buildKey(color: const Color(0xFFEBA345), noteNumber: 5),
                    buildKey(color: const Color(0xFFDE9007), noteNumber: 6),
                    buildKey(color: const Color(0xFFE63434), noteNumber: 7),
                    buildKey(color: const Color(0xFFE37474), noteNumber: 8),
                    buildKey(color: const Color(0xFFE7B2B2), noteNumber: 9),
                    buildKey(color: const Color(0xFFAFD6EB), noteNumber: 10),
                    buildKey(color: const Color(0xFF4EB3E8), noteNumber: 11),
                    buildKey(color: const Color(0xFF1391EC), noteNumber: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
