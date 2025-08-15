import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/domain/constants/appcolors.dart';
import 'package:myapp/domain/constants/cubits/themecubits.dart';
import 'package:myapp/screens/chat_screen/chat_screen.dart';
import 'package:myapp/screens/contacts/contect_screen/contact_screen.dart';
import 'package:myapp/screens/profile_screen/pofile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final arrContacts = const [
    {"img": "img1.png", "name": "Ethan Carter", "lastseen": "See you tomorrow!"},
    {"img": "img2.png", "name": "Sophia Bennett", "lastseen": "I'm on my way"},
    {"img": "img3.png", "name": "Group Chat", "lastseen": "Sounds good!"},
    {"img": "img4.png", "name": "Liam Harper", "lastseen": "I'll be there in 10 minutes"},
    {"img": "img5.png", "name": "Olivia Turner", "lastseen": "Let's meet at the usual spot"},
    {"img": "img6.png", "name": "Noah Foster", "lastseen": "I'm running a bit late"},
    {"img": "img7.png", "name": "Ava Mitchell", "lastseen": "I'm almost there"},
    {"img": "img8.png", "name": "Lucas Reed", "lastseen": "I'm on my way"},
    {"img": "img9.png", "name": "Isabella Coleman", "lastseen": "I'm almost there"},
  ];

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF141a1f) : const Color(0xFFf3f4f6),
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF141a1f) : const Color(0xFFf3f4f6),
        elevation: 0,
        centerTitle: true,
        leading: Builder( // Drawer ko open karne ke liye Builder ka use kiya hai
          builder: (context) {
            return IconButton(
              icon: Icon(
                Icons.menu,
                color: isDarkMode ? Colors.white : const Color(0xFF0d141c),
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer(); // Drawer ko open karega
              },
            );
          },
        ),
        title: Text(
          "Chats",
          style: TextStyle(
            color: isDarkMode ? Colors.white : const Color(0xFF0d141c),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.person_add_outlined,
              color: isDarkMode ? Colors.white : const Color(0xFF0d141c),
            ),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactScreen()));
            },
          ),
          IconButton(
            icon: Icon(
              Icons.edit,
              color: isDarkMode ? Colors.white : const Color(0xFF0d141c),
            ),
            onPressed: () {
              context.read<ThemeCubit>().toggletheme();
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      // Yahan drawer widget add kiya gaya hai
      drawer: Drawer(
        backgroundColor: isDarkMode ? AppColors.scaffolddark : AppColors.scaffoldlight,
        child: ProfileScreen(), // Drawer ke andar ProfileScreen ka content
      ),
      body: ListView.builder(
        itemCount: arrContacts.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChatScreen()),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage('assets/images/${arrContacts[index]["img"]}'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          arrContacts[index]["name"].toString(),
                          style: TextStyle(
                            color: isDarkMode ? AppColors.textdarkmode : AppColors.textlightmode,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          arrContacts[index]["lastseen"].toString(),
                          style: TextStyle(
                            color: isDarkMode ? const Color(0xFF9daebe) : const Color(0xFF49739c),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
