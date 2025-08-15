import 'package:flutter/material.dart';
import 'package:myapp/domain/constants/appcolors.dart';
import 'package:myapp/screens/chat_screen/chat_screen.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  final arrContacts = const [
    {"img": "sophia_clark.png", "name": "Sophia Clark", "lastseen": "Online"},
    {"img": "ethan_bennett.png", "name": "Ethan Bennett", "lastseen": "Last seen 2h ago"},
    {"img": "olivia_harper.png", "name": "Olivia Harper", "lastseen": "Online"},
    {"img": "liam_foster.png", "name": "Liam Foster", "lastseen": "Last seen 1d ago"},
    {"img": "ava_mitchell.png", "name": "Ava Mitchell", "lastseen": "Online"},
    {"img": "noah_carter.png", "name": "Noah Carter", "lastseen": "Last seen 3d ago"},
    {"img": "isabella_reed.png", "name": "Isabella Reed", "lastseen": "Online"},
    {"img": "jackson_hayes.png", "name": "Jackson Hayes", "lastseen": "Last seen 1w ago"},
    {"img": "mia_morgan.png", "name": "Mia Morgan", "lastseen": "Online"},
    {"img": "aiden_parker.png", "name": "Aiden Parker", "lastseen": "Last seen 2w ago"},
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDarkMode ? AppColors.textdarkmode : AppColors.textlightmode;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF141A1F) : const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF141A1F) : const Color(0xFFF3F4F6),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: primaryColor,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          "New Chat",
          style: TextStyle(
            color: primaryColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // Search bar as a Sliver
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: 45,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isDarkMode ? const Color(0xFF2B3640) : const Color(0xFFE7EDF4),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search,
                      color: isDarkMode ? AppColors.hintdarkmode : AppColors.hintlightmode,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        style: TextStyle(
                          color: primaryColor,
                        ),
                        decoration: InputDecoration(
                          hintText: "Search",
                          hintStyle: TextStyle(
                            color: isDarkMode ? AppColors.hintdarkmode : AppColors.hintlightmode,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Action buttons as slivers
          SliverList(
            delegate: SliverChildListDelegate([
              _buildActionButton(
                context,
                icon: Icons.person_add_alt_1_outlined,
                text: "Add new contact",
                onTap: () {
                  // TODO: Add navigation code
                },
              ),
              const Divider(height: 1, indent: 70, endIndent: 16),
              _buildActionButton(
                context,
                icon: Icons.group_add_outlined,
                text: "Create new group",
                onTap: () {
                  // TODO: Add navigation code
                },
              ),
            ]),
          ),
          
          // Contacts heading as a Sliver
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Contacts",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? const Color(0xFF9daebe) : const Color(0xFF49739c),
                  ),
                ),
              ),
            ),
          ),
          
          // Contacts list as a SliverList
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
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
                                  color: primaryColor,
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
              childCount: arrContacts.length,
            ),
          ),
        ],
      ),
    );
  }

  // Custom widget to build the action buttons (Add Contact/Create Group)
  Widget _buildActionButton(BuildContext context, {
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDarkMode ? AppColors.textdarkmode : AppColors.textlightmode;
    final avatarBgColor = isDarkMode ? const Color(0xFF2B3640) : const Color(0xFFE7EDF4);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: avatarBgColor,
              radius: 28,
              child: Icon(
                icon,
                size: 28,
                color: primaryColor,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              text,
              style: TextStyle(
                color: primaryColor,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
