import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            child: Icon(Icons.person, size: 50),
          ),
          const SizedBox(height: 20),

          const Text("Nama: Faruq", style: TextStyle(fontSize: 20)),
          const Text("Email: dafi@gmail.com", style: TextStyle(fontSize: 16)),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () => logout(context),
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}
