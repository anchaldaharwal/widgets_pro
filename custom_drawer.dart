import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  final String userName;

  const CustomDrawer({
    super.key,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30.0),

            CircleAvatar(
              radius: 40.0,
              backgroundColor: Colors.cyan,
              child: const Icon(Icons.person, size: 50, color: Colors.white),
            ),

            const SizedBox(height: 10),

            Text(
              "   $userName",
              style: const TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            const Divider(height: 1, color: Colors.black26),
          ],
        ),
      ),
    );
  }
}
