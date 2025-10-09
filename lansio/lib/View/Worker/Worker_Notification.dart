import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationItem {
  final String title;
  final String time;
  bool isRead;

  NotificationItem({
    required this.title,
    required this.time,
    this.isRead = false,
  });
}

class WorkerNotification extends StatefulWidget {
  const WorkerNotification({super.key});

  @override
  State<WorkerNotification> createState() => _WorkerNotificationState();
}

class _WorkerNotificationState extends State<WorkerNotification>
    with SingleTickerProviderStateMixin {
  final List<NotificationItem> _notifications = [
    NotificationItem(title: 'New Job Assigned', time: '5 min ago', isRead: false),
    NotificationItem(title: 'Job Schedule Updated', time: '30 min ago', isRead: true),
    NotificationItem(title: 'Site Location Changed', time: 'Today', isRead: false),
    NotificationItem(title: 'Payment Processed', time: '2 days ago', isRead: true),
    NotificationItem(title: 'Team Feedback Received', time: '3 days ago', isRead: false),
  ];

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _removeNotification(int index) {
    setState(() {
      final dismissedItem = _notifications.removeAt(index);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green.shade300,
          content: Text(
            '${dismissedItem.title} removed',
            style: const TextStyle(color: Colors.white),
          ),
          action: SnackBarAction(
            label: 'UNDO',
            textColor: Colors.white,
            onPressed: () {
              setState(() {
                _notifications.insert(index, dismissedItem);
              });
            },
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Notifications',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.green.shade400,
        elevation: 2,
      ),
      body: Stack(
        children: [
          // 🌄 Background Image
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://images.unsplash.com/photo-1503264116251-35a269479413?auto=format&fit=crop&w=800&q=80",
                ),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.green.withOpacity(0.2),
                  BlendMode.darken,
                ),
              ),
            ),
          ),

          // 🌫 Gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green.withOpacity(0.5), Colors.transparent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // ✨ Notification List
          FadeTransition(
            opacity: _fadeAnimation,
            child: _notifications.isEmpty
                ? const Center(
                    child: Text(
                      'No new notifications.',
                      style: TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _notifications.length,
                    itemBuilder: (context, index) {
                      final item = _notifications[index];
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Dismissible(
                          key: Key(item.title + item.time),
                          direction: DismissDirection.startToEnd,
                          background: Container(
                            decoration: BoxDecoration(
                              color: Colors.red.shade400,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.symmetric(horizontal: 20.0),
                            child: const Icon(Icons.delete, color: Colors.white),
                          ),
                          onDismissed: (direction) {
                            _removeNotification(index);
                          },
                          child: NotificationCard(
                            item: item,
                            onCheckboxChanged: (bool? newValue) {
                              setState(() {
                                item.isRead = newValue ?? false;
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final NotificationItem item;
  final ValueChanged<bool?> onCheckboxChanged;

  const NotificationCard({
    super.key,
    required this.item,
    required this.onCheckboxChanged,
  });

  @override
  Widget build(BuildContext context) {
    final Color borderColor = item.isRead ? Colors.green.shade100 : Colors.green.shade400;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: borderColor,
          width: item.isRead ? 1.0 : 2.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Title
          Expanded(
            child: Text(
              item.title,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: item.isRead ? FontWeight.normal : FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          // Time + Checkbox
          Row(
            children: [
              Text(
                item.time,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 24,
                height: 24,
                child: Checkbox(
                  value: item.isRead,
                  onChanged: onCheckboxChanged,
                  activeColor: Colors.green.shade700,
                  checkColor: Colors.white,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}