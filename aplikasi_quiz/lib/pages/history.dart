import 'package:flutter/material.dart';
import 'home.dart';
import 'leaderboard.dart';
import 'profile.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F8),
      body: Stack(
        children: [
          // 🔵 BACKGROUND ATAS
          Container(
            height: 500,
            width: double.infinity,
            color: const Color(0xFF071B31),
          ),

          Column(
            children: [
              SafeArea(
                bottom: false,
                child: _header(),
              ),

              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF2F5F8),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: const [
                      HistoryCard(
                        title: "Challenge 1 Easy",
                        result: "4/10",
                        date: "12 Feb 2026",
                      ),
                      HistoryCard(
                        title: "Challenge 2 Medium",
                        result: "7/10",
                        date: "10 Feb 2026",
                      ),
                      HistoryCard(
                        title: "Challenge 3 Hard",
                        result: "9/15",
                        date: "08 Feb 2026",
                      ),
                      HistoryCard(
                        title: "Challenge 4 Extreme",
                        result: "12/20",
                        date: "05 Feb 2026",
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      // 🔽 NAVBAR (TETAP)
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildCustomFAB(),
      bottomNavigationBar: _buildBottomNavbar(context),
    );
  }

  // ================= HEADER =================
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: const [
          Text(
            "History",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// ================= HISTORY CARD =======================
// ======================================================

class HistoryCard extends StatelessWidget {
  final String title;
  final String result;
  final String date;

  const HistoryCard({
    super.key,
    required this.title,
    required this.result,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // ICON (TETAP)
          const CircleAvatar(
            radius: 26,
            backgroundColor: Color(0xFFE6ECF5),
            child: Icon(
              Icons.quiz,
              color: Color(0xFF071B31),
            ),
          ),
          const SizedBox(width: 14),

          // INFO (JUDUL DIGANTI)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  date,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          // RESULT (4/10)
          Text(
            result,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF071B31),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// ================= NAVBAR (REUSE) =====================
// ======================================================

Widget _buildCustomFAB() {
  return Container(
    height: 65,
    width: 65,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.white, width: 4),
      shape: BoxShape.circle,
    ),
    child: FloatingActionButton(
      onPressed: () {},
      backgroundColor: const Color(0xFF071B31),
      shape: const CircleBorder(),
      child: const Icon(Icons.add, color: Colors.white, size: 32),
    ),
  );
}

Widget _buildBottomNavbar(BuildContext context) {
  return BottomAppBar(
    height: 70,
    color: Colors.white,
    shape: const CircularNotchedRectangle(),
    notchMargin: 8,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          },
          icon: const Icon(Icons.home, size: 32),
          color: Colors.grey[400],
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.history,
              size: 32, color: Color(0xFF071B31)),
        ),
        const SizedBox(width: 40),
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const LeaderboardScreen()),
            );
          },
          icon: Icon(Icons.bar_chart_rounded,
              size: 32, color: Colors.grey[400]),
        ),
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          },
          icon: Icon(Icons.person_outline,
              size: 32, color: Colors.grey[400]),
        ),
      ],
    ),
  );
}
