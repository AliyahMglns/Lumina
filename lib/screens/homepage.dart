import 'package:flutter/material.dart';
import 'home.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: Colors.blue.withValues(alpha: 0.1),
            height: 1.0,
          ),
        ),
        title: Image.asset('assets/images/lumina.png', height: 45),
      ),
      // Wrapped the entire body in GestureDetector for "touch anywhere"
      body: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HomeFile()),
          );
        },
        child: Container(
          width: double.infinity,
          height: double.infinity, // Ensures the whole screen is tappable
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFE0F2FE), // Light blue top
                Color(0xFFFFFFFF), // White bottom
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              
              // 3. Central Diamond Logo
              Image.asset(
                'assets/images/logo.png',
                width: 320, 
              ),
              
              const SizedBox(height: 5), 
              
              // Subtitle Text with slight upward shift
              Transform.translate(
                offset: const Offset(0, -15), 
                child: const Text(
                  'Your Luminous Gallery',
                  style: TextStyle(
                    fontSize: 20,
                    letterSpacing: 1.5,
                    color: Colors.black87,
                  ),
                ),
              ),
              
              const Spacer(flex: 3),
              
              // Bottom Prompt
              const Text(
                'touch anywhere',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                ),
              ),
              
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
