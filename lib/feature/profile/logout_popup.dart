import 'package:flutter/material.dart';
import 'package:ubti_helpdesk/core/storage/local_storage.dart';

import '../../core/route/route_generator.dart';

void showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          "Logout",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text(
          "Are you sure you want to logout?",
          style: TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.grey),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              LocalStorage.prefs.setBool("isLoggedIn", false);
              Navigator.pushNamedAndRemoveUntil(
                context,
                RouteName.login,
                (route) => false,
              );
            },
            child: const Text("Logout"),
          ),
        ],
      );
    },
  );
}
