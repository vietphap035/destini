import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adventure Story',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _storyIndex = 0;

  final List<Map<String, dynamic>> _storyData = [
    {
      'storyText':
      'Bạn đang đứng trước cổng một khu rừng kỳ lạ. Bạn muốn bước vào hay quay lại?',
      'choice1': {'text': 'Bước vào rừng', 'nextStory': 2},
      'choice2': {'text': 'Quay lại', 'nextStory': 1},
    },
    {
      'storyText':
      'Bạn quay lại và phát hiện một ngọn núi lửa đang phun trào! Bạn chạy hay tìm chỗ trú?',
      'choice1': {'text': 'Chạy ngay', 'nextStory': 3},
      'choice2': {'text': 'Tìm chỗ trú', 'nextStory': 4},
    },
    {
      'storyText':
      'Trong rừng, bạn tìm thấy một hang động phát sáng. Bạn muốn khám phá hay đi tiếp?',
      'choice1': {'text': 'Khám phá hang', 'nextStory': 5},
      'choice2': {'text': 'Đi tiếp vào rừng', 'nextStory': 6},
    },
    {
      'storyText': 'Bạn chạy thoát khỏi thảm hoạ! Bạn sống sót!',
      'choice1': {'text': 'Chơi lại', 'nextStory': 0},
      'choice2': {'text': 'Chơi lại', 'nextStory': 0},
    },
    {
      'storyText':
      'Bạn trú dưới một gốc cây... nhưng bị mắc kẹt! Bạn thua cuộc!',
      'choice1': {'text': 'Thử lại', 'nextStory': 0},
      'choice2': {'text': 'Thử lại', 'nextStory': 0},
    },
    {
      'storyText':
      'Trong hang, bạn tìm thấy viên pha lê huyền thoại! Bạn chiến thắng!',
      'choice1': {'text': 'Chơi lại', 'nextStory': 0},
      'choice2': {'text': 'Chơi lại', 'nextStory': 0},
    },
    {
      'storyText':
      'Bạn đi lạc trong rừng và không thể tìm đường về. Bạn thất bại!',
      'choice1': {'text': 'Chơi lại', 'nextStory': 0},
      'choice2': {'text': 'Chơi lại', 'nextStory': 0},
    },
  ];

  void _nextStory(int choice) {
    setState(() {
      _storyIndex =
      _storyData[_storyIndex]['choice$choice']['nextStory'] as int;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentStory = _storyData[_storyIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Destini'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              currentStory['storyText'] as String,
              textAlign: TextAlign.center,
              style:
              const TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: () => _nextStory(1),
              child: Text(
                currentStory['choice1']['text'] as String,
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            const SizedBox(height: 10.0),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: () => _nextStory(2),
              child: Text(
                currentStory['choice2']['text'] as String,
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}