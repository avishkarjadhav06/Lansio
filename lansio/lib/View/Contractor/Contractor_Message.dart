import 'package:flutter/material.dart';
import 'package:lansio/View/Contractor/Contractor_Chat_Page.dart';
class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  // Dummy chat data
  final List<Map<String, dynamic>> chatList = [
    {
      'name': 'Rohit Contractor',
      'message': 'Sure, I’ll share the quotation soon!',
      'time': '10:45 AM',
      'unread': 2,
      'profile': 'assets/contractor1.jpg',
    },
    {
      'name': 'Nikita Worker',
      'message': 'The flooring work is completed successfully!',
      'time': '9:10 AM',
      'unread': 0,
      'profile': 'assets/worker1.jpg',
    },
    {
      'name': 'Amit Contractor',
      'message': 'Can we schedule a meeting tomorrow to discuss tiles?',
      'time': 'Yesterday',
      'unread': 4,
      'profile': 'assets/contractor2.jpg',
    },
    {
      'name': 'Meera Worker',
      'message': 'I’ll be available at 11:00 AM for the painting job.',
      'time': 'Mon',
      'unread': 0,
      'profile': 'assets/worker2.jpg',
    },
    {
      'name': 'Vikram Contractor',
      'message': 'Please share your project requirements once again.',
      'time': 'Sun',
      'unread': 1,
      'profile': 'assets/contractor3.jpg',
    },
    {
      'name': 'Sonia Worker',
      'message': 'The materials have arrived. Work can start tomorrow.',
      'time': 'Sat',
      'unread': 3,
      'profile': 'assets/worker3.jpg',
    },
    {
      'name': 'Arjun Contractor',
      'message': 'Let’s finalize the budget this evening.',
      'time': 'Fri',
      'unread': 0,
      'profile': 'assets/contractor4.jpg',
    },
    {
      'name': 'Tina Worker',
      'message': 'I’ve updated the task status in the report.',
      'time': 'Thu',
      'unread': 5,
      'profile': 'assets/worker4.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bottomSafePadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: chatList.length,
            padding: EdgeInsets.only(
              top: 10,
              bottom: bottomSafePadding + 80,
            ),
            itemBuilder: (context, index) {
              final chat = chatList[index];

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () async {
                    // Navigate to ChatPage correctly with required parameters
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UserChatPage(
                          contactName: chat['name'],
                          contactImage: chat['profile'],
                        ),
                      ),
                    );

                    // Mark messages as read
                    setState(() {
                      chatList[index]['unread'] = 0;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    clipBehavior: Clip.none,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.12),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      leading: Stack(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundImage: AssetImage(chat['profile']),
                          ),
                          if (chat['unread'] > 0)
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                width: 14,
                                height: 14,
                                decoration: const BoxDecoration(
                                  color: Colors.teal,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                      title: Text(
                        chat['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.5,
                          color: Colors.black87,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          chat['message'],
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 14,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            chat['time'],
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          if (chat['unread'] > 0)
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Colors.teal,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                chat['unread'].toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 10, right: 8),
        child: FloatingActionButton(
          backgroundColor: Colors.teal,
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('New Chat feature coming soon...')),
            );
          },
          child: const Icon(Icons.chat_bubble_outline, color: Colors.white),
        ),
    ),
);
}
}