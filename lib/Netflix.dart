import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Netflix Clone',
      theme: ThemeData.dark(), // Netflix uses a dark theme
      home: const NetflixSplashScreen(),
    );
  }
}

class NetflixSplashScreen extends StatefulWidget {
  const NetflixSplashScreen({super.key});

  @override
  State<NetflixSplashScreen> createState() => _NetflixSplashScreenState();
}

class _NetflixSplashScreenState extends State<NetflixSplashScreen> with TickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Standard Netflix background
      body: Center(
        child: Lottie.asset(
          'Assets/Netflix Logo Swoop.json',
          controller: _controller,
          onLoaded: (composition) {
            // Configure the controller duration to match the Lottie file
            _controller
              ..duration = composition.duration
              ..forward().then((value) {
                // Navigate to Home Screen after animation finishes
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              });
          },
        ),
      ),
    );
  }
}

// Simple Home Screen Placeholder
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Netflix Home")),
      body: const Center(child: Text("Welcome to Netflix Clone")),
    );
  }
}