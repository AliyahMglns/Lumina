import 'package:flutter/material.dart';

class AboutFile extends StatelessWidget {
  const AboutFile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.blueGrey, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "About Lumina",
          style: TextStyle(
            fontFamily: 'CenturyGothic', 
            color: Colors.blueGrey, 
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            // The main crystal logo icon
            Image.asset(
              'assets/images/logo.png', // Updated to match your uploaded file
              height: 150, 
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            // The Lumina text branding image
            Image.asset(
              'assets/images/lumina.png', 
              height: 50, 
              fit: BoxFit.contain,
            ),
            const Text(
              "v1.0.0",
              style: TextStyle(fontFamily: 'CenturyGothic', color: Colors.grey),
            ),
            const SizedBox(height: 40),
            _buildInfoCard(
              "The Inspiration", 
              "Lumina was born from the idea that every moment has a glow worth keeping. Designed as a minimalist digital scrapbook, it provides a seamless space to archive 'luminous' memories through a clean, distraction-free interface. The integrated QR-sharing system is designed to allow users to instantly sync and share their curated collections with others, bridging the gap between personal archives and social connection."
            ),
            const SizedBox(height: 20),
            _buildInfoCard(
              "Developer", 
              "Aliyah M. Maglonso\nBSIT Student\nPUP Biñan Campus"
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title, 
            style: const TextStyle(
              fontFamily: 'CenturyGothic', 
              fontWeight: FontWeight.bold, 
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content, 
            style: const TextStyle(
              fontFamily: 'CenturyGothic', 
              color: Colors.blueGrey,
            ),
          ),
        ],
      ),
    );
  }
}