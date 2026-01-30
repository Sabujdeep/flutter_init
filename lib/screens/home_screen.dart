import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Receive arguments from LoginScreen
    final Map<String, dynamic> userData =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final username = userData['username'] ?? "Unknown";
    final firstName = userData['firstName'] ?? " ";
    final lastName = userData['lastName'] ?? " ";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome, $username!',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            Text("Name: $firstName $lastName")
          ],
        ),
      ),
    );
  }
}
