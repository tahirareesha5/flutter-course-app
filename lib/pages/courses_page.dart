import 'package:flutter/material.dart';

// ==================== COURSES PAGE ====================
class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // List of courses with title and description
    final List<Map<String, String>> courses = [
      {
        'title': 'Flutter for Beginners',
        'description': 'Learn the basics of Flutter and build your first app',
      },
      {
        'title': 'Dart Programming',
        'description': 'Master Dart language fundamentals and advanced concepts',
      },
      {
        'title': 'UI/UX Design',
        'description': 'Create beautiful and user-friendly mobile interfaces',
      },
      {
        'title': 'Firebase Integration',
        'description': 'Connect your app to Firebase for backend services',
      },
      {
        'title': 'State Management',
        'description': 'Learn Provider, Bloc, and other state management solutions',
      },
      {
        'title': 'RESTful APIs',
        'description': 'Integrate external APIs and handle HTTP requests',
      },
      {
        'title': 'Animation in Flutter',
        'description': 'Create smooth and engaging animations for your app',
      },
      {
        'title': 'Local Database',
        'description': 'Store data locally using SQLite and Hive',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Courses'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
            child: ListTile(
              // Course icon
              leading: CircleAvatar(
                backgroundColor: Colors.blue,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Course title
              title: Text(
                courses[index]['title']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              // Course description
              subtitle: Text(
                courses[index]['description']!,
                style: const TextStyle(color: Colors.grey),
              ),
              // Arrow icon
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Show a message when course is tapped
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('You selected: ${courses[index]['title']}'),
                    backgroundColor: Colors.blue,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
