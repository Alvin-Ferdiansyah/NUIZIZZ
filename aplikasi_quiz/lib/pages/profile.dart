import 'package:flutter/material.dart';
import 'home.dart';
import 'leaderboard.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F8),
      body: Stack(
        children: [
          // 🔵 BACKGROUND ATAS (SAMA DENGAN LEADERBOARD)
          Container(
            height: 260,
            width: double.infinity,
            color: const Color(0xFF071B31),
          ),

          Column(
            children: [
              SafeArea(bottom: false, child: _header()),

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
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _profileCard(),
                        const SizedBox(height: 20),
                        _statsHorizontal(),
                        const SizedBox(height: 22),

                        const SizedBox(height: 28),
                        _sectionTitle("GENERAL"),
                        _menuTile(
                          icon: Icons.person,
                          title: "Edit Profile",
                          subtitle: "Update your personal data",
                        ),
                        _menuTile(
                          icon: Icons.lock,
                          title: "Security",
                          subtitle: "Change password & security",
                        ),
                        _menuTile(
                          icon: Icons.notifications,
                          title: "Notifications",
                          subtitle: "Manage notification settings",
                        ),
                        _menuTile(
                          icon: Icons.logout,
                          title: "Logout",
                          subtitle: "Sign out from your account",
                          danger: true,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      // 🔽 NAVBAR (MODEL LEADERBOARD)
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
            "Profile",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          Icon(Icons.settings, color: Colors.white),
        ],
      ),
    );
  }

  // ================= PROFILE CARD =================
  Widget _profileCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 42,
            backgroundColor: const Color(0xFFE6ECF5),
            backgroundImage: const AssetImage("assets/profil.png"),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                "Muhammad Asiq",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(width: 6),
              Icon(Icons.verified, color: Colors.amber, size: 18),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            "Level Challenger • 1200 Point",
            style: TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // ================= STATS (HORIZONTAL FULL) =================
  Widget _statsHorizontal() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: const [
          HorizontalInfoBadge(
            icon: Icons.emoji_events,
            label: "Win",
            value: "18",
          ),
          SizedBox(height: 12),
          HorizontalInfoBadge(
            icon: Icons.check_circle,
            label: "Accuracy",
            value: "87%",
          ),
          SizedBox(height: 12),
          HorizontalInfoBadge(icon: Icons.quiz, label: "Quiz", value: "24"),
          SizedBox(height: 12),
          HorizontalInfoBadge(
            icon: Icons.leaderboard,
            label: "Rank",
            value: "#2",
          ),
        ],
      ),
    );
  }

  // ================= BADGES =================

  // ================= SECTION TITLE =================
  Widget _sectionTitle(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.black54,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ================= MENU TILE =================
  Widget _menuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    bool danger = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: danger
              ? Colors.red.withOpacity(0.1)
              : const Color(0xFFE6ECF5),
          child: Icon(
            icon,
            color: danger ? Colors.red : const Color(0xFF071B31),
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: danger ? Colors.red : Colors.black,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}

// ======================================================
// ================= COMPONENTS =========================
// ======================================================

// 🔹 HORIZONTAL INFO BADGE
class HorizontalInfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const HorizontalInfoBadge({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE6ECF5),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF071B31), size: 20),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF071B31),
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF071B31),
            ),
          ),
        ],
      ),
    );
  }
}

// 🔹 BADGE ICON
class _Badge extends StatelessWidget {
  final IconData icon;
  const _Badge(this.icon);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 22,
      backgroundColor: const Color(0xFFE6ECF5),
      child: Icon(icon, color: const Color(0xFF071B31)),
    );
  }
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

// ================= NAVBAR (LEADERBOARD STYLE) =================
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
          icon: Icon(Icons.history, size: 32, color: Colors.grey[400]),
        ),
        const SizedBox(width: 40),
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LeaderboardScreen()),
            );
          },
          icon: const Icon(Icons.bar_chart_rounded, size: 32),
          color: Colors.grey[400],
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.person_outline, size: 32, color: Color(0xFF071B31)),
        ),
      ],
    ),
  );
}
