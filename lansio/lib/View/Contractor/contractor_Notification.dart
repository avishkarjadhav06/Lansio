import 'package:flutter/material.dart';

// --- Notification Data Model (define once in your file) ---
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

// --- Notification Screen Implementation ---
class ContractorNotification extends StatefulWidget {
  const ContractorNotification({super.key});

  @override
  State<ContractorNotification> createState() => _ContractorNotificationState();
}

class _ContractorNotificationState extends State<ContractorNotification> {
  // Sample Data matching the sketch
  final List<NotificationItem> _notifications = [
    NotificationItem(
      title: 'New Service Request',
      time: '10 min ago',
      isRead: false,
    ),
    NotificationItem(
      title: 'Payment Confirmation',
      time: '1 hour ago',
      isRead: true,
    ),
    NotificationItem(
      title: 'Feedback Received',
      time: 'Yesterday',
      isRead: false,
    ),
    NotificationItem(
      title: 'Job Accepted/Rejected',
      time: '2 days ago',
      isRead: true,
    ),
    NotificationItem(
      title: 'Contract Update',
      time: '3 days ago',
      isRead: false,
    ),
  ];

  // Function to remove the item from the list
  void _removeNotification(int index) {
    setState(() {
      final dismissedItem = _notifications.removeAt(index);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${dismissedItem.title} removed'),
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () {
              // Re-insert the item if the user clicks UNDO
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
      // appBar: PreferredSize(
      //   preferredSize: Size.fromHeight(40),
      //   child: ClipRRect(
      //     borderRadius: BorderRadiusGeometry.circular(20),
      //     child: AppBar(
      //       centerTitle: true,
      //       title: Text("Notification",style: TextStyle(fontWeight: FontWeight.w600,color: Color.fromARGB(255, 255, 255, 255)),),
      //       // 1. Set the background color to transparent
      //       backgroundColor: Colors.transparent,
      //       // 2. Remove the shadow (elevation)
      //       elevation: 0,

      //       // 3. Use the flexibleSpace property for the gradient
      //       flexibleSpace: Container(
      //         decoration: const BoxDecoration(
      //           gradient: LinearGradient(
      //             begin: Alignment.topLeft,
      //             end: Alignment.bottomRight,
      //             colors: <Color>[
      //               Color.fromARGB(255, 90, 161, 75), // A light green
      //               Color.fromARGB(255, 70, 227, 78), // A darker green
      //             ],
      //           ),
      //         ),
      //       ),
      //     ),),),
      backgroundColor: Colors.grey.shade50, // Light background for contrast
      body: _notifications.isEmpty
          ? const Center(
              child: Text(
                'No new notifications.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final item = _notifications[index];

                // --- Dismissible Widget for Swipe-to-Remove ---
                return Dismissible(
                  key: Key(
                    item.title + item.time,
                  ), // Unique key for Dismissible
                  direction: DismissDirection.startToEnd, // Only swipe right
                  // The background shown during the swipe
                  background: Container(
                    color: Colors.red.shade700,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),

                  // Action when the item is dismissed
                  onDismissed: (direction) {
                    _removeNotification(index);
                  },

                  // --- Notification Card ---
                  child: NotificationCard(
                    item: item,
                    onCheckboxChanged: (bool? newValue) {
                      setState(() {
                        item.isRead = newValue ?? false;
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}

// --- 3. Individual Notification Card Widget ---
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
    // The visual style of the box around the text in your sketch
    final Color borderColor = item.isRead
        ? Colors.grey.shade300
        : Colors.green.shade700;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        // Add border to mimic the boxes drawn in the sketch
        border: Border.all(
          color: borderColor,
          width: item.isRead ? 1.0 : 2.0, // Thicker border for unread
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // --- Notification Title ---
          Expanded(
            child: Text(
              item.title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: item.isRead ? FontWeight.normal : FontWeight.bold,
                color: item.isRead ? Colors.black54 : Colors.black87,
              ),
            ),
          ),

          // --- Time and Checkbox (Corner Elements) ---
          Row(
            children: [
              // Time in the corner
              Text(
                item.time,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              const SizedBox(width: 8),
              // Checkbox
              SizedBox(
                width: 24, // Control the size of the checkbox area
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

// --- Example Main Function to Run the App ---
