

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


import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    Color iconColor = isDarkMode ? Colors.white : const Color(0xFF0d141c);

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF141a1f) : const Color(0xFFf3f4f6),
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF141a1f) : const Color(0xFFf3f4f6),
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Profile",
          style: TextStyle(
            color: iconColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Settings button functionality
            },
            icon: Icon(
              Icons.settings,
              color: iconColor,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile Picture Section
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/user_profile.png'),
            ),
            const SizedBox(height: 10),
            Text(
              "Sophia Carter",
              style: TextStyle(
                color: iconColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "@sophiacarter",
              style: TextStyle(
                color: isDarkMode ? Colors.white70 : Colors.black54,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Edit Profile functionality
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isDarkMode ? const Color(0xFF282f34) : const Color(0xFFe2e4e8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              child: Text(
                "Edit Profile",
                style: TextStyle(
                  color: iconColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30),
            // About Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "About",
                  style: TextStyle(
                    color: iconColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: Text(
                "A passionate photographer and traveler, capturing moments and exploring the world.",
                style: TextStyle(
                  color: isDarkMode ? Colors.white70 : Colors.black54,
                  fontSize: 15,
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Settings Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Settings",
                  style: TextStyle(
                    color: iconColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            _buildSettingsItem(context, 'Notifications', Icons.notifications_outlined, isDarkMode),
            _buildSettingsItem(context, 'Privacy', Icons.security_outlined, isDarkMode),
            _buildSettingsItem(context, 'Security', Icons.lock_outline, isDarkMode),
            _buildSettingsItem(context, 'Help', Icons.help_outline, isDarkMode),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem(BuildContext context, String title, IconData icon, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      child: ListTile(
        leading: Icon(icon, color: isDarkMode ? Colors.white : Colors.black54),
        title: Text(
          title,
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(CupertinoIcons.chevron_right, color: isDarkMode ? Colors.white54 : Colors.black54),
        onTap: () {
          // Handle item tap
        },
      ),
    );
  }
}
