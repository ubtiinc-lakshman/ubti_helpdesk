import 'package:flutter/material.dart';
import 'package:ubti_helpdesk/common/widget/common_appbar.dart';

import '../../core/storage/local_storage.dart';
import 'logout_popup.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final userName = LocalStorage.prefs.getString("userName");
  final email = LocalStorage.prefs.getString("email");

  @override
  Widget build(BuildContext context) {
    return CommonAppBarWrapper(
      child: Scaffold(
        //  backgroundColor: const Color(0xFFF4F6FA),
        appBar: CommonAppBar(),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // Modern Avatar Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Profile Image
                      CircleAvatar(
                        radius: 55,
                        backgroundImage:
                            AssetImage('assets/images/profile.jpg'),
                      ),

                      const SizedBox(height: 16),

                      // Name
                      Text(
                        userName ?? "User Name",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Email
                      Text(
                        email ?? "User Email",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Tagline
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Local AI Assistant User',
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Options List
                _buildOption(Icons.person_outline, 'Edit Profile',
                    onTap: () {}),
                _buildOption(Icons.lock_outline, 'Change Password',
                    onTap: () {}),
                /*_buildOption(Icons.notifications_outlined, 'Notifications',
                    onTap: () {}),
                _buildOption(Icons.help_outline, 'Help & Support', onTap: () {}),
                */
                _buildOption(Icons.logout, 'Logout', onTap: () {
                  showLogoutDialog(context);
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOption(IconData icon, String title,
      {required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 26, color: Colors.blueAccent),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios,
                size: 16, color: Colors.black38),
          ],
        ),
      ),
    );
  }
}
