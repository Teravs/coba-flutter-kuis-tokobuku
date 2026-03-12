import 'package:flutter/material.dart';
import '../core/app_color.dart';

class ProfilePage extends StatelessWidget {
  final String username;

  const ProfilePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: AppColor.primary,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.account_circle,
              size: 100,
              color: Colors.grey,
            ),

            const SizedBox(height: 20),

            Text(
              "Username: $username",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text("User Book App"),
          ],
        ),
      ),
    );
  }
}