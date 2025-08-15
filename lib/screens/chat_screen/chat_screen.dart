import 'package:flutter/material.dart';
import 'package:myapp/domain/constants/appcolors.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Current theme ko detect karein light ya dark ke liye
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    // HTML ke hisaab se colors ko set karein
    final scaffoldColor = isDarkMode ? const Color(0xFF141A1F) : const Color(0xFFF3F4F6);
    final senderTextColor = isDarkMode ? const Color(0xFF9DAEBE) : const Color(0xFF49739C);
    
    return Scaffold(
      backgroundColor: scaffoldColor,
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF141A1F) : const Color(0xFFF3F4F6),
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDarkMode ? AppColors.textdarkmode : AppColors.textlightmode,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          "Sophia",
          style: TextStyle(
            color: isDarkMode ? AppColors.textdarkmode : AppColors.textlightmode,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.videocam_outlined,
              color: isDarkMode ? AppColors.textdarkmode : AppColors.textlightmode,
            ),
            onPressed: () {},
          ),
          // HTML mein ek hi icon hai, isliye dusra hata diya gaya hai
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              children: [
                // Chat conversation UI
                // Date/Time divider
                Center(
                  child: Text(
                    "Today 10:23 AM",
                    style: TextStyle(
                      color: senderTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Sent message (Right aligned)
                const SentMessage(
                  text: "Hey Sophia, I'm running a bit late. Can you check if the keys are still at the front desk?",
                  sender: "Ethan",
                  profileImage: "assets/images/ethan_profile.png", // Replace with your asset path
                ),
                const SizedBox(height: 16),

                // Received message (Left aligned)
                const ReceivedMessage(
                  text: "Sure, I'll check right now.",
                  sender: "Sophia",
                  profileImage: "assets/images/sophia_profile.png", // Replace with your asset path
                ),
                const SizedBox(height: 16),

                // Date/Time divider
                Center(
                  child: Text(
                    "Yesterday 5:36 PM",
                    style: TextStyle(
                      color: senderTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Sent message
                const SentMessage(
                  text: "Thanks a lot!",
                  sender: "Ethan",
                  profileImage: "assets/images/ethan_profile.png",
                ),
                const SizedBox(height: 16),

                // Received message
                const ReceivedMessage(
                  text: "Your package arrived! It's downstairs.",
                  sender: "Sophia",
                  profileImage: "assets/images/sophia_profile.png",
                ),
                const SizedBox(height: 16),

                // Sent message
                const SentMessage(
                  text: "Perfect, I'll grab it after lunch.",
                  sender: "Ethan",
                  profileImage: "assets/images/ethan_profile.png",
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
          // Input field aur icons
          ChatInputWidget(),
        ],
      ),
    );
  }
}

// Left-aligned chat bubble for received messages
class ReceivedMessage extends StatelessWidget {
  final String text;
  final String sender;
  final String profileImage;

  const ReceivedMessage({
    required this.text,
    required this.sender,
    required this.profileImage,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final messageColor = isDarkMode ? const Color(0xFF2B3640) : const Color(0xFFE7EDF4);
    final textColor = isDarkMode ? Colors.white : const Color(0xFF0D141C);
    final senderTextColor = isDarkMode ? const Color(0xFF9DAEBE) : const Color(0xFF49739C);

    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(profileImage),
            radius: 20,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sender,
                  style: TextStyle(color: senderTextColor, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: messageColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    text,
                    style: TextStyle(color: textColor, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Right-aligned chat bubble for sent messages
class SentMessage extends StatelessWidget {
  final String text;
  final String sender;
  final String profileImage;

  const SentMessage({
    required this.text,
    required this.sender,
    required this.profileImage,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    // Sent message color dark mode mein alag hai
    final messageColor = isDarkMode ? const Color(0xFFDCE8F3) : const Color(0xFF0C7FF2);
    final textColor = isDarkMode ? const Color(0xFF141A1F) : Colors.white;
    final senderTextColor = isDarkMode ? const Color(0xFF9DAEBE) : const Color(0xFF49739C);

    return Align(
      alignment: Alignment.centerRight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  sender,
                  style: TextStyle(color: senderTextColor, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: messageColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    text,
                    style: TextStyle(color: textColor, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundImage: AssetImage(profileImage),
            radius: 20,
          ),
        ],
      ),
    );
  }
}

// Message input field at the bottom
class ChatInputWidget extends StatelessWidget {
  const ChatInputWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final inputBgColor = isDarkMode ? const Color(0xFF2B3640) : const Color(0xFFE7EDF4);
    final inputTextColor = isDarkMode ? Colors.white : const Color(0xFF0D141C);
    final hintColor = isDarkMode ? const Color(0xFF9DAEBE) : const Color(0xFF49739C);

    return Container(
      color: isDarkMode ? const Color(0xFF141A1F) : const Color(0xFFF3F4F6),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          CircleAvatar(
            backgroundImage: const AssetImage("assets/images/ethan_profile.png"), // Replace with your asset path
            radius: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: inputBgColor,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: TextField(
                minLines: 1,
                maxLines: 5,
                style: TextStyle(color: inputTextColor),
                decoration: InputDecoration(
                  hintText: "Message",
                  hintStyle: TextStyle(color: hintColor),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.image_outlined,
            color: hintColor,
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.mic_none_outlined,
            color: hintColor,
          ),
        ],
      ),
    );
  }
}
