import 'package:flutter/material.dart';

// ==================== CONTACT PAGE ====================
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Us'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.contact_mail,
                      size: 80,
                      color: Colors.orange,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Get In Touch',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'We\'d love to hear from you!',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              
              // Email section
              _buildContactCard(
                icon: Icons.email,
                title: 'Email',
                value: 'support@courseapp.com',
                color: Colors.orange,
              ),
              const SizedBox(height: 20),
              
              // Phone section
              _buildContactCard(
                icon: Icons.phone,
                title: 'Phone',
                value: '+1 (555) 123-4567',
                color: Colors.orange,
              ),
              const SizedBox(height: 20),
              
              // Address section
              _buildContactCard(
                icon: Icons.location_on,
                title: 'Address',
                value: '123 Learning Street, Education City, EC 12345',
                color: Colors.orange,
              ),
              const SizedBox(height: 20),
              
              // Website section
              _buildContactCard(
                icon: Icons.language,
                title: 'Website',
                value: 'www.courseapp.com',
                color: Colors.orange,
              ),
              const SizedBox(height: 30),
              
              // Social media info
              const Center(
                child: Column(
                  children: [
                    Text(
                      'Follow Us',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      '@courseapp on all social media platforms',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget to build contact information cards
  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
