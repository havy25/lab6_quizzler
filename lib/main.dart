import 'package:flutter/material.dart';
import 'package:lab6_quizzler/ResultPage.dart';
import 'package:lab6_quizzler/model/question.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: QuizPage());
  }
}

class QuizPage extends StatefulWidget {
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _counter = 0;
  int _correctCount = 0;

  Color? trueButtonColor;
  Color? falseButtonColor;

  final List<Question> questions = [
    Question(
      questionText:
          'Thầy ThS Ngô Lê Quân là giảng viên dạy Môn Lập trình đa nền tảng đúng không?',
      correctAnswer: true,
    ),
    Question(
      questionText: 'Hạ Vy là người tạo ra project này đúng không',
      correctAnswer: true,
    ),
    Question(
      questionText: 'Con chim sẻ ngoại trừ biết bay còn biết bơi?',
      correctAnswer: false,
    ),
    Question(
      questionText: 'Kim cương là chất cứng nhất tự nhiên trên Trái Đất',
      correctAnswer: true,
    ),
    Question(
      questionText: 'Phân của loài wombat có dạng khối lập phương',
      correctAnswer: true,
    ),
    Question(
      questionText:
          'Vạn Lý Trường Thành có thể nhìn thấy rõ ràng từ Mặt Trăng bằng mắt thường',
      correctAnswer: false,
    ),
  ];

  void checkAnswer(bool selectedAnswer) {
    // lấy đáp án đúng là true hay false
    bool _correcAnswer = questions[_counter].correctAnswer;

    // kiểm tra để chuyển màu button
    setState(() {
      //nếu đúng chuyển background color thành xanh
      if (selectedAnswer == _correcAnswer) {
        _correctCount++;

        if (selectedAnswer == true) {
          trueButtonColor = Colors.green;
        } else {
          falseButtonColor = Colors.green;
        }
      }
      // nếu sai thì hiên thị đáp án đúng - btn có color màu xanh
      else {
        if (selectedAnswer == true) {
          trueButtonColor = Colors.red;
          falseButtonColor = Colors.green;
        } else {
          trueButtonColor = Colors.green;
          falseButtonColor = Colors.red;
        }
      }
    });

    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        if (_counter < questions.length - 1) {
          _counter++;
          trueButtonColor = null;
          falseButtonColor = null;
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ResultPage(
                correctCount: _correctCount,
                totalQuestions: questions.length,
              ),
            ),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Quiz Test", style: TextStyle(color: Colors.white)),
          centerTitle: true,
          backgroundColor: Colors.purpleAccent,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  questions[_counter].questionText,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black, fontSize: 22),
                ),
                Column(
                  children: [
                    _buildButton(
                      'Đúng',
                      trueButtonColor ?? Colors.white,
                      () => checkAnswer(true),
                    ),
                    const SizedBox(height: 20),
                    _buildButton(
                      'Sai',
                      falseButtonColor ?? Colors.white,
                      () => checkAnswer(false),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

ElevatedButton _buildButton(String text, Color color, VoidCallback onPressed) {
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: color,
      minimumSize: Size(double.infinity, 60),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.black38, width: 2),
      ),
    ),
    child: Text(text, style: TextStyle(fontSize: 18, color: Colors.black)),
  );
}
