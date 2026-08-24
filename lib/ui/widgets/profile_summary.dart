import 'package:flutter/material.dart';
import 'package:taskmanagement/data/auth_utility.dart';
import 'package:taskmanagement/ui/screens/update_profile_screen.dart';
import 'package:taskmanagement/data/network_caller.dart';

class ProfileSummary extends StatelessWidget {
  const ProfileSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green,
      child: ListTile(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const UpdateProfileScreen()));
        },
        leading: const CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: Text(
          AuthUtility.email ?? 'Unknown User',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.logout, color: Colors.white),
          onPressed: () {
            NetworkCaller.gotoLogin();
          },
        ),
      ),
    );
  }
}
