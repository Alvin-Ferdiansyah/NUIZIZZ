import 'package:aplikasi_quiz/pages/history.dart';
import 'package:flutter/material.dart';
import 'level.dart';
import 'leaderboard.dart';
import 'profile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const double horizontalPadding = 30.0;

    return Scaffold(
      backgroundColor: const Color(0xFF071B31),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildCustomFAB(),
      bottomNavigationBar: _buildBottomNavbar(context),
      body: Stack(
        children: [
          // Background Stars
          Positioned(
            top: 130,
            left: 60,
            child: Image.asset(
              "assets/bintang.png",
              width: 40,
              opacity: const AlwaysStoppedAnimation(0.4),
            ),
          ),
          Positioned(
            top: 280,
            right: 10,
            child: Image.asset(
              "assets/bintang.png",
              width: 50,
              opacity: const AlwaysStoppedAnimation(0.3),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              clipBehavior: Clip.none,
              child: Column(
                children: [
                  _buildHeader(),
                  const SizedBox(height: 40),
                  _buildWeeklyCard(), // VERSI TERBARU DENGAN MAHKOTA
                  const SizedBox(height: 70),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // White Bottom Panel
                      Container(
                        width: double.infinity,
                        constraints: BoxConstraints(
                          minHeight: MediaQuery.of(context).size.height * 0.75,
                        ),
                        decoration: const BoxDecoration(
                          color: Color(0xFFF1F4F7),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(40),
                            topRight: Radius.circular(40),
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(
                          horizontalPadding,
                          220,
                          horizontalPadding,
                          120,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Difficulty Level",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF333333),
                              ),
                            ),
                            const SizedBox(height: 20),
                            _buildGridDifficulty(context),
                          ],
                        ),
                      ),
                      // Daily Quiz Card (Floating dengan Inner Shadow)
                      Positioned(
                        top: 30,
                        left: horizontalPadding,
                        right: horizontalPadding,
                        child: _buildDailyQuizCard(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET WEEKLY CARD (VERSI FIX MAHKOTA) ---
  Widget _buildWeeklyCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      height: 160,
      decoration: BoxDecoration(
        color: const Color(0xFF1A4A5F),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // 1. Mahkota Background (Ditaruh paling bawah di stack agar jadi background)
            Positioned(
              right: -35,
              bottom: -30,
              child: Opacity(
                opacity: 0.25,
                child: Image.asset(
                  "assets/mahk.png",
                  width: 190, // 🔥 lebih besar
                  color: const Color.fromARGB(
                    75,
                    255,
                    255,
                    255,
                  ), // 🤍 jadi putih
                  colorBlendMode: BlendMode.srcIn,
                ),
              ),
            ),

            // 2. Label Glassmorphism di atas
            Positioned(
              top: 45,
              left: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "This Week Of The Quiz",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            // 3. Profil & Points
            Positioned(
              bottom: 25,
              left: 20,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.asset(
                        "assets/profil.png",
                        width: 45,
                        height: 45,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Danncow",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20, // 🔥 lebih tegas
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "1200 points",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyQuizCard() {
    return Container(
      height: 155,
      decoration: BoxDecoration(
        color: const Color(0xFF1D3E5E),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.35),
                      blurRadius: 15,
                      spreadRadius: -8,
                      offset: const Offset(7, 7),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 35,
                top: 20,
                bottom: 20,
                right: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Daily Quiz",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Text(
                    "Play earn, compete",
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                  const SizedBox(height: 12),
                  _buildSlimButton(),
                ],
              ),
            ),
            Positioned(
              right: 40,
              bottom: 8,
              child: Image.asset("assets/dailyquiz.png", width: 110),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlimButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [Color(0xFF6B7F8F), Color(0xFF4A5B6A)],
        ),
      ),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shadowColor: Colors.transparent,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          minimumSize: const Size(0, 32),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          "Join a quiz",
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildGridDifficulty(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 30,
      mainAxisSpacing: 30,
      childAspectRatio: 0.90,
      children: [
        // EASY → BISA DIKLIK
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LevelScreen()),
            );
          },
          child: _difficultyItem(
            "Easy",
            "10 Challenges",
            const Color(0xFF86B817),
            "assets/Vectoreasy.png",
          ),
        ),

        // YANG LAIN MASIH DIAM
        _difficultyItem(
          "Medium",
          "15 Challenges",
          const Color(0xFF4A68B1),
          "assets/Vectormedium.png",
        ),
        _difficultyItem(
          "Hard",
          "20 Challenges",
          const Color(0xFFD32F2F),
          "assets/Vectorhard.png",
        ),
        _difficultyItem(
          "Extreme",
          "25 Challenges",
          const Color(0xFF673AB7),
          "assets/Vectorextreme.png",
        ),
      ],
    );
  }

  Widget _difficultyItem(
    String title,
    String desc,
    Color color,
    String imagePath,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: color, width: 6.0),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.15),
                      blurRadius: 12,
                      spreadRadius: -6,
                      offset: const Offset(4, 4),
                    ),
                  ],
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(imagePath, height: 35, width: 35),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    desc,
                    style: const TextStyle(
                      color: Colors.black45,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              "assets/profil.png",
              width: 48,
              height: 48,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Good Afternoon!",
                style: TextStyle(color: Colors.white60, fontSize: 12),
              ),
              Text(
                "Muhammad Asiq",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.menu, color: Colors.white, size: 28),
        ],
      ),
    );
  }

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
          // HOME
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.home, size: 32),
            color: const Color(0xFF071B31),
          ),

          // HISTORY
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
            icon: Icon(Icons.history, size: 32, color: Colors.grey[400]),
          ),

          const SizedBox(width: 40),

          // 🔥 LEADERBOARD
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LeaderboardScreen()),
              );
            },
            icon: Icon(
              Icons.bar_chart_rounded,
              size: 32,
              color: Colors.grey[400],
            ),
          ),

          // PROFILE
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
            icon: Icon(Icons.person_outline, size: 32, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }
}
