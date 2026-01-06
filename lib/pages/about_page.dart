import 'package:flutter/material.dart';

// ==================== ABOUT PAGE ====================
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App icon and name
              Center(
                child: Column(
                  children: const [
                    Icon(
                      Icons.school,
                      size: 80,
                      color: Colors.green,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Course App',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Version 1.0.0',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              
              // About information
              const Text(
                'About This App',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Course App is a simple learning platform designed for students who want to explore various courses in mobile development, programming, and design.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 20),
              
              const Text(
                'Our Mission',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'To make learning accessible, fun, and engaging for everyone. We believe in empowering students with the skills they need to succeed in the digital world.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 20),
              
              // Features list
              const Text(
                'Features',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              _buildFeatureItem('📚 Wide range of courses'),
              _buildFeatureItem('🎯 Beginner-friendly content'),
              _buildFeatureItem('📱 Mobile-first design'),
              _buildFeatureItem('💡 Easy navigation'),
              _buildFeatureItem('🔐 Secure login system'),
              _buildFeatureItem('📞 24/7 Support available'),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget to build feature items
  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}
