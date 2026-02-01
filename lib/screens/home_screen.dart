import 'package:flutter/material.dart';
import '../widgets/navbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> userData =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final username = userData['username'] ?? "Unknown";
    final firstName = userData['firstName'] ?? " ";
    final lastName = userData['lastName'] ?? " ";

    final pages = [
      // Home
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome, $username!',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            Text("Name: $firstName $lastName"),
          ],
        ),
      ),

      // About
      const Center(
        child: Text("About Page", style: TextStyle(fontSize: 24)),
      ),

      // More
      const Center(
        child: Text("More Options", style: TextStyle(fontSize: 24)),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
