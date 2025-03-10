import 'package:flutter/material.dart';

void main() {
  runApp(FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flashcard App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome to Flashcard App",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueAccent),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CategoryScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                textStyle: TextStyle(fontSize: 20),
              ),
              child: Text("Choose Category"),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Category")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            categoryButton(context, "Science", Colors.green),
            SizedBox(height: 20),
            categoryButton(context, "Web Technology", Colors.orange),
            SizedBox(height: 20),
            categoryButton(context, "Mobile App Development", Colors.purple),
          ],
        ),
      ),
    );
  }

  Widget categoryButton(BuildContext context, String title, Color color) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => FlashcardScreen(category: title)),
        );
      },
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        backgroundColor: color,
        textStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      child: Text(title),
    );
  }
}

class FlashcardScreen extends StatefulWidget {
  final String category;
  FlashcardScreen({required this.category});

  @override
  _FlashcardScreenState createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  Map<String, List<Map<String, String>>> flashcardCategories = {
    "Science": [
      {"question": "What is the chemical formula of water?", "answer": "H2O"},
      {"question": "What planet is known as the Red Planet?", "answer": "Mars"},
      {"question": "What force keeps us on the ground?", "answer": "Gravity"},
    ],
    "Web Technology": [
      {"question": "What does HTML stand for?", "answer": "HyperText Markup Language"},
      {"question": "Which tag is used to create a hyperlink?", "answer": "<a>"},
      {"question": "What does CSS stand for?", "answer": "Cascading Style Sheets"},
    ],
    "Mobile App Development": [
      {"question": "What language is used in Flutter?", "answer": "Dart"},
      {"question": "What is a StatelessWidget?", "answer": "A widget that does not change its state"},
      {"question": "What command is used to create a new Flutter project?", "answer": "flutter create project_name"},
    ],
  };

  int currentIndex = 0;
  bool showAnswer = false;
  int score = 0;

  List<Map<String, String>> get flashcards => flashcardCategories[widget.category]!;

  void nextCard(bool correct) {
    setState(() {
      if (correct) score++;
      showAnswer = false;
      if (currentIndex < flashcards.length - 1) {
        currentIndex++;
      } else {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text("Quiz Finished"),
            content: Text("Your score: $score/${flashcards.length}"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    currentIndex = 0;
                    score = 0;
                  });
                },
                child: Text("Restart"),
              ),
            ],
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                showAnswer ? flashcards[currentIndex]["answer"]! : flashcards[currentIndex]["question"]!,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                setState(() => showAnswer = !showAnswer);
              },
              child: Text("Show Answer"),
            ),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => nextCard(true),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: Text("Correct"),
                ),
                SizedBox(width: 30),
                ElevatedButton(
                  onPressed: () => nextCard(false),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: Text("Incorrect"),
                ),
              ],
            ),
            SizedBox(height: 25),
            Text("Score: $score", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
