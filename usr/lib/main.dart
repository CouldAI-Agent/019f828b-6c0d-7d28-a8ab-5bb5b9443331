import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const CarGameApp());
}

class CarGameApp extends StatelessWidget {
  const CarGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Game & Music',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MainMenuScreen(),
      },
    );
  }
}

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  bool _isMobileDataOn = false; // Simulated check for mobile data

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Game & Music'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.directions_car, size: 80, color: Colors.blue),
              const SizedBox(height: 24),
              const Text(
                'Welcome to the Car Game!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'Note: This app requires Mobile Data to be turned on to play.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.redAccent),
              ),
              const SizedBox(height: 24),
              SwitchListTile(
                title: const Text('Simulate Mobile Data Turned On'),
                value: _isMobileDataOn,
                onChanged: (val) {
                  setState(() {
                    _isMobileDataOn = val;
                  });
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _isMobileDataOn
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const GameScreen()),
                        );
                      }
                    : null,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Game', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  double carPosition = 0; // -1 (left) to 1 (right)
  double obstacleY = -1;
  double obstacleX = 0;
  int score = 0;
  int highScore = 0; // Saved locally in a real app
  bool isPlaying = false;
  bool isMusicPlaying = false;
  Timer? gameTimer;
  Random random = Random();

  void startGame() {
    setState(() {
      isPlaying = true;
      score = 0;
      obstacleY = -1;
      carPosition = 0;
      obstacleX = (random.nextDouble() * 2) - 1;
    });

    gameTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      updateGame();
    });
  }

  void updateGame() {
    setState(() {
      obstacleY += 0.05;

      // Collision detection
      if (obstacleY > 0.8 && obstacleY < 1.0) {
        if ((carPosition - obstacleX).abs() < 0.3) {
          gameOver();
        }
      }

      if (obstacleY > 1.2) {
        obstacleY = -1;
        obstacleX = (random.nextDouble() * 2) - 1;
        score++;
      }
    });
  }

  void gameOver() {
    gameTimer?.cancel();
    setState(() {
      isPlaying = false;
      if (score > highScore) {
        highScore = score;
      }
    });
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Game Over!'),
        content: Text('Your Score: $score\nHigh Score: $highScore'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  void toggleMusic() {
    setState(() {
      isMusicPlaying = !isMusicPlaying;
      // In a real app, this would control an audio player plugin.
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isMusicPlaying ? 'Music playing' : 'Music stopped'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Score: $score | High Score: $highScore'),
        actions: [
          IconButton(
            icon: Icon(isMusicPlaying ? Icons.music_note : Icons.music_off),
            onPressed: toggleMusic,
            tooltip: 'Toggle Music',
          ),
        ],
      ),
      body: GestureDetector(
        onHorizontalDragUpdate: (details) {
          if (!isPlaying) return;
          setState(() {
            carPosition += details.delta.dx / 150;
            carPosition = carPosition.clamp(-1.0, 1.0);
          });
        },
        child: Container(
          color: Colors.grey[800],
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              // Road lines
              Center(
                child: Container(
                  width: 5,
                  height: double.infinity,
                  color: Colors.white54,
                ),
              ),
              // Obstacle
              if (isPlaying)
                Align(
                  alignment: Alignment(obstacleX, obstacleY),
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              // Car
              Align(
                alignment: Alignment(carPosition, 0.9),
                child: const Icon(
                  Icons.directions_car,
                  size: 60,
                  color: Colors.blue,
                ),
              ),
              if (!isPlaying)
                Center(
                  child: ElevatedButton(
                    onPressed: startGame,
                    child: const Text('START GAME',
                        style: TextStyle(fontSize: 20)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
