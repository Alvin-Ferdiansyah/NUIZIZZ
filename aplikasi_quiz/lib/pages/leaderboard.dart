import 'package:aplikasi_quiz/pages/history.dart';
import 'package:flutter/material.dart';
import 'home.dart';
import 'profile.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final users = [
      {"name": "Danncow", "point": 1200},
      {"name": "Muhammad Asiq", "point": 1100},
      {"name": "Achmad Bagas", "point": 900},
      {"name": "Thoriq Maulana", "point": 856},
      {"name": "Firky Ferdiansyah", "point": 788},
      {"name": "Maulana Andrien", "point": 500},
      {"name": "Aldan Firmansyah", "point": 480},
      {"name": "Abdul Hasyim", "point": 450},
      {"name": "Griya Cici", "point": 420},
      {"name": "Vano Harsyid", "point": 400},
    ];

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFF1F4F7),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildCustomFAB(),
      bottomNavigationBar: _buildBottomNavbar(context),

      body: Stack(
        children: [
          // 🔵 BIRU MENTOK ATAS
          Container(
            height: 200,
            width: double.infinity,
            color: const Color(0xFF071B31),
          ),

          // ================= ISI =================
          Column(
            children: [
              SafeArea(
                bottom: false,
                child: _buildHeader(),
              ),
              const SizedBox(height: 16),

              // ⬜ PANEL PUTIH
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
                  padding: const EdgeInsets.fromLTRB(24, 30, 24, 20),
                  child: ListView.separated(
                    itemCount: users.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final user = users[index];

                      return TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration:
                            Duration(milliseconds: 400 + (index * 80)),
                        curve: Curves.easeOut,
                        builder: (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, 30 * (1 - value)),
                              child: child,
                            ),
                          );
                        },
                        child: LeaderboardItem(
                          rank: index + 1,
                          name: user["name"] as String,
                          point: user["point"] as int,
                          isCurrentUser:
                              user["name"] == "Muhammad Asiq",
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ================= HEADER =================
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage("assets/profil.png"),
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
          const Icon(Icons.menu, color: Colors.white),
        ],
      ),
    );
  }

  // ================= FAB =================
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

  // ================= NAVBAR =================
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
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
            icon: Icon(Icons.history, size: 32, color: Colors.grey[400]),
          ),
          const SizedBox(width: 40),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.bar_chart_rounded,
              size: 32,
              color: Color(0xFF071B31),
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
            icon:
                Icon(Icons.person_outline, size: 32, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// ================= LEADERBOARD ITEM ===================
// ======================================================

class LeaderboardItem extends StatelessWidget {
  final int rank;
  final String name;
  final int point;
  final bool isCurrentUser;

  const LeaderboardItem({
    super.key,
    required this.rank,
    required this.name,
    required this.point,
    this.isCurrentUser = false,
  });

  Color get backgroundColor {
    if (rank == 1) return const Color(0xFFFFE54C);
    if (rank == 2) return const Color.fromARGB(255, 91, 169, 202);
    if (rank == 3) return const Color(0xFFFFB74D);
    return Colors.white;
  }

  bool get isTopOne => rank == 1;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: 18,
            vertical: isTopOne ? 18 : 14,
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(22),
            border: isCurrentUser
                ? Border.all(color: const Color(0xFF071B31), width: 2)
                : null,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Text(
                "$rank.",
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: isTopOne ? 18 : 16,
                ),
              ),
              const SizedBox(width: 14),
              const CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage("assets/profil.png"),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: isTopOne ? 16 : 14,
                      ),
                    ),
                    Text(
                      "$point pts",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              if (rank <= 3)
                Icon(
                  Icons.emoji_events,
                  size: isTopOne ? 30 : 24,
                  color: Colors.black,
                ),
            ],
          ),
        ),

        // 🔥 BADGE YOU
        if (isCurrentUser)
          Positioned(
            top: -6,
            right: 16,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF071B31),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "YOU",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
