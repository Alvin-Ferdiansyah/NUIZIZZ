import 'dart:async';
import 'package:flutter/material.dart';
import 'result.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  /// ================= TIMER =================
  static const int totalTime = 60;
  int currentTime = 60;
  Timer? timer;

  /// ================= HASIL QUIZ =================
  int correctAnswers = 0;
  int elapsedTime = 0;

  /// ================= DATA SOAL =================
  final List<Map<String, dynamic>> questions = [
    {
      "question":
          "Apa yang dilemparkan ke dalam kotak sebagai ‘Gaco’ dalam permainan Engklek?",
      "options": ["Pecahan Keramik", "Daun Kering", "Batu Kecil", "Biji Karet"],
      "correct": 0,
    },
    {
      "question":
          "Alat apa yang digunakan dalam permainan Egrang agar bisa berjalan tinggi?",
      "options": ["Papan Kayu", "Bambu Panjang", "Tali Tambang", "Pipa Besi"],
      "correct": 1,
    },
    {
      "question":
          "Berapa jumlah total lubang kecil dalam papan Congklak yang standar?",
      "options": ["10 Lubang", "12 Lubang", "14 Lubang", "16 Lubang"],
      "correct": 2,
    },
    {
      "question":
          "Permainan Nusantara yang menggunakan bola dari anyaman rotan adalah...",
      "options": ["Sepak Takraw", "Lompat Tali", "Bola Bekel", "Kasti"],
      "correct": 0,
    },
    {
      "question": "Perhatikan gambar berikut!\nPermainan apakah ini?",
      "image": "assets/Karung.jpg",
      "options": ["Balap Karung", "Tarik Tambang", "Egrang", "Bentengan"],
      "correct": 0,
    },
    {
      "question": "Cara memainkan permainan pada gambar di atas adalah...",
      "image": "assets/Karung.jpg",
      "options": [
        "Melompat menggunakan karung",
        "Berjalan di atas bambu",
        "Melempar bola",
        "Berlari sambil membawa tongkat"
      ],
      "correct": 0,
    },
    {
      "question": "Perhatikan gambar berikut!\nApa nama permainan ini?",
      "image": "assets/gasing.jpg",
      "options": ["Bekel", "Gasing", "Congklak", "Kelereng"],
      "correct": 1,
    },
    {
      "question": "Permainan gasing dimainkan dengan cara...",
      "image": "assets/gasing.jpg",
      "options": [
        "Diputar menggunakan tali",
        "Dipukul dengan kayu",
        "Dilempar ke udara",
        "Ditendang ke arah lawan"
      ],
      "correct": 0,
    },
    {
      "question":
          "Permainan lompat tali tradisional biasanya menggunakan tali dari...",
      "options": ["Karet Gelang", "Benang Wol", "Rotan", "Plastik"],
      "correct": 0,
    },
    {
      "question": "Bentengan adalah permainan yang mengutamakan...",
      "options": [
        "Kerja sama tim",
        "Keberuntungan",
        "Kecepatan lari",
        "Kekuatan fisik"
      ],
      "correct": 0,
    },
  ];

  int currentIndex = 0;
  int? selectedAnswer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  /// ================= TIMER =================
  void startTimer() {
    timer?.cancel();
    currentTime = totalTime;

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (currentTime > 0) {
        setState(() {
          currentTime--;
          elapsedTime++;
        });
      } else {
        t.cancel();
        nextQuestion();
      }
    });
  }

  /// ================= NEXT =================
  void nextQuestion() {
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        selectedAnswer = null;
        startTimer();
      });
    } else {
      timer?.cancel();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            correctAnswers: correctAnswers,
            totalQuestions: questions.length,
            timeSpent: elapsedTime,
            challengeTitle: "Challenge 1 - Easy",
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentData = questions[currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFF0B2B4C),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// ================= HEADER =================
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new,
                        color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Center(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.55,
                        height: 5,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: currentTime / totalTime,
                            backgroundColor: Colors.white24,
                            valueColor: const AlwaysStoppedAnimation(
                              Color(0xFF5FB9D4),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF5FB9D4),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "${currentIndex + 1}/${questions.length}",
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 70),

              /// ================= QUESTION CARD =================
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: Colors.black, width: 1.2),
                ),
                child: Column(
                  children: [
                    if (currentData["image"] != null) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.asset(
                          currentData["image"],
                          height: 160,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                    Text(
                      currentData["question"],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              /// ================= ANSWERS =================
              ...List.generate(
                currentData["options"].length,
                (index) => buildOption(
                  index,
                  currentData["options"][index],
                  currentData["correct"],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= OPTION =================
  Widget buildOption(int index, String text, int correctIndex) {
    final bool isSelected = selectedAnswer == index;
    final bool isCorrect = index == correctIndex;
    final bool showResult = selectedAnswer != null;

    Color bgColor = Colors.white;
    IconData? icon;

    if (showResult) {
      if (isCorrect) {
        bgColor = const Color(0xFFACFFBB);
        icon = Icons.check;
      } else if (isSelected) {
        bgColor = const Color(0xFFFAACAD);
        icon = Icons.close;
      }
    }

    return GestureDetector(
      onTap: selectedAnswer == null
          ? () {
              setState(() {
                selectedAnswer = index;
                if (index == correctIndex) {
                  correctAnswers++;
                }
              });

              Future.delayed(const Duration(seconds: 2), () {
                if (mounted) nextQuestion();
              });
            }
          : null,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        constraints: const BoxConstraints(minHeight: 58),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black, width: 1.2),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
            if (icon != null)
              Icon(icon, size: 20, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}
