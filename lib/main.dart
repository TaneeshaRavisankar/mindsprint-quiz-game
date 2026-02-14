import 'package:flutter/material.dart';

void main() {
  runApp(const MindSprintApp());
}

class MindSprintApp extends StatelessWidget {
  const MindSprintApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomeScreen(),
    );
  }
}

List<int> leaderboard = [];

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A90E2), Color(0xFF9013FE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "MindSprint",
                style: TextStyle(
                    fontSize: 36,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const QuizScreen()));
                },
                child: const Text("Start Quiz"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LeaderboardScreen()));
                },
                child: const Text("Leaderboard"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, Object>> questions = [
    {
      "question": "What is Flutter?",
      "options": ["SDK", "Database", "OS", "Browser"],
      "answer": "SDK"
    },
    {
      "question": "Who developed Flutter?",
      "options": ["Apple", "Google", "Microsoft", "Meta"],
      "answer": "Google"
    },
    {
      "question": "Flutter uses which language?",
      "options": ["Java", "Kotlin", "Dart", "Swift"],
      "answer": "Dart"
    },
    {
      "question": "Which widget is immutable?",
      "options": ["StatefulWidget", "StatelessWidget", "Container", "Scaffold"],
      "answer": "StatelessWidget"
    },
    {
      "question": "Which function starts Flutter app?",
      "options": ["startApp()", "runApp()", "mainApp()", "launchApp()"],
      "answer": "runApp()"
    },
    {
      "question": "Flutter is used for?",
      "options": ["Web only", "Mobile only", "Cross-platform", "Backend"],
      "answer": "Cross-platform"
    },
    {
      "question": "Which widget provides structure?",
      "options": ["Text", "Scaffold", "Icon", "Row"],
      "answer": "Scaffold"
    },
    {
      "question": "setState() is used in?",
      "options": ["StatelessWidget", "StatefulWidget", "Container", "Column"],
      "answer": "StatefulWidget"
    },
    {
      "question": "Which company owns Dart?",
      "options": ["Google", "Apple", "IBM", "Amazon"],
      "answer": "Google"
    },
    {
      "question": "Flutter apps compile to?",
      "options": ["Java only", "Native code", "HTML only", "Python"],
      "answer": "Native code"
    },
  ];

  void answerQuestion(String selected) {
    if (selected == questions[currentQuestion]["answer"]) {
      score++;
    }

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
      });
    } else {
      leaderboard.add(score);
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => ResultScreen(score: score)));
    }
  }

  @override
  Widget build(BuildContext context) {
    var question = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(title: const Text("Quiz Time")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              question["question"] as String,
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            ...(question["options"] as List<String>).map((option) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: ElevatedButton(
                  onPressed: () => answerQuestion(option),
                  child: Text(option),
                ),
              );
            }).toList()
          ],
        ),
      ),
    );
  }
}

class ResultScreen extends StatelessWidget {
  final int score;
  const ResultScreen({super.key, required this.score});

  String get feedback {
    if (score >= 8) return "Excellent!";
    if (score >= 5) return "Good Job!";
    return "Try Again!";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Your Score: $score",
                style:
                const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(feedback,
                style:
                const TextStyle(fontSize: 20, color: Colors.deepPurple)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const WelcomeScreen()),
                        (route) => false);
              },
              child: const Text("Back to Home"),
            )
          ],
        ),
      ),
    );
  }
}

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    leaderboard.sort((a, b) => b.compareTo(a));

    return Scaffold(
      appBar: AppBar(title: const Text("Leaderboard")),
      body: ListView.builder(
        itemCount: leaderboard.length,
        itemBuilder: (context, index) => ListTile(
          leading: Text("#${index + 1}"),
          title: Text("Score: ${leaderboard[index]}"),
        ),
      ),
    );
  }
}
