import 'package:flutter/material.dart';
import 'quiz.dart'; // pastikan file quiz.dart ada di project

class SoalScreen extends StatelessWidget {
  const SoalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071B31), // SAMA DENGAN LEVEL
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 20),

            /// AREA PUTIH
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFF1F4F7),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
                child: GridView.builder(
                  itemCount: 10,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    return SoalCard(
                      number: index + 1,
                      isUnlocked: index == 0,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// HEADER ATAS
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Text(
              'QUEST 1',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white, size: 28),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class SoalCard extends StatelessWidget {
  final int number;
  final bool isUnlocked;

  const SoalCard({
    super.key,
    required this.number,
    required this.isUnlocked,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (isUnlocked) {
          // Pindah ke QuizScreen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const QuizScreen(),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A4A5F),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: Colors.black, width: 3),
        ),
        child: Stack(
          children: [
            /// NOMOR
            Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                number.toString().padLeft(2, '0'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 50,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),

            /// KOTAK KECIL (LEVEL AKTIF)
            if (isUnlocked)
              Positioned(
                bottom: 20,
                right: 20,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                ),
              ),

            /// GEMBOK (LEVEL TERKUNCI)
            if (!isUnlocked)
              Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: const Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: EdgeInsets.only(right: 20, bottom: 20),
                    child: Icon(
                      Icons.lock,
                      color: Colors.white,
                      size: 44,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
