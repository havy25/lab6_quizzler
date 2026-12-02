import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final int correctCount;
  final int totalQuestions;

  const ResultPage({super.key, required this.correctCount, required this.totalQuestions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kết quả', style: TextStyle(color: Colors.white),), centerTitle: true, backgroundColor: Colors.purpleAccent,),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Hoàn thành bài quiz!", style: TextStyle(fontSize: 24, color: Colors.green)),
            SizedBox(height: 20),
            Text("Số câu đúng: $correctCount / $totalQuestions", style: TextStyle(fontSize: 18)),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Làm lại"),
            ),
          ],
        ),
      ),
    );
  }
}
