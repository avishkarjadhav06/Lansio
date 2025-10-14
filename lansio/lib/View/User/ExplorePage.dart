// ignore_for_file: file_names
import 'package:flutter/material.dart';

class Explorepage extends StatefulWidget {
  final int initialTabIndex;
  const Explorepage({super.key, required this.initialTabIndex});

  @override
  State<Explorepage> createState() => _ExplorepageState();
}

class _ExplorepageState extends State<Explorepage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  late int _selectedIndex;

  // List of Contractors
  final List<Map<String, dynamic>> contractors = [
    {
      'name': 'Ramesh Patil',
      'type': 'Civil Contractor',
      'address': 'Pune, Maharashtra',
      'rating': 4.8,
      'image': 'https://randomuser.me/api/portraits/men/31.jpg',
      'connected': false,
    },
    {
      'name': 'Amit Singh',
      'type': 'Electrical Contractor',
      'address': 'Nashik, Maharashtra',
      'rating': 4.5,
      'image': 'https://randomuser.me/api/portraits/men/32.jpg',
      'connected': false,
    },
    {
      'name': 'Anjali Sharma',
      'type': 'Landscape Designer',
      'address': 'Mumbai, Maharashtra',
      'rating': 4.6,
      'image': 'https://randomuser.me/api/portraits/women/44.jpg',
      'connected': false,
    },
    {
      'name': 'Rajesh Verma',
      'type': 'Garden Architect',
      'address': 'Nagpur, Maharashtra',
      'rating': 4.7,
      'image': 'https://randomuser.me/api/portraits/men/45.jpg',
      'connected': false,
    },
  ];

  // List of Workers
  final List<Map<String, dynamic>> workers = [
    {
      'name': 'Vikas Jadhav',
      'type': 'Plumber',
      'address': 'Kolhapur, Maharashtra',
      'rating': 4.6,
      'image': 'https://randomuser.me/api/portraits/men/55.jpg',
      'connected': false,
    },
    {
      'name': 'Suresh Pawar',
      'type': 'Painter',
      'address': 'Mumbai, Maharashtra',
      'rating': 4.7,
      'image': 'https://randomuser.me/api/portraits/men/56.jpg',
      'connected': false,
    },
    {
      'name': 'Priya Deshmukh',
      'type': 'Plant Care Specialist',
      'address': 'Pune, Maharashtra',
      'rating': 4.7,
      'image': 'https://randomuser.me/api/portraits/women/66.jpg',
      'connected': false,
    },
    {
      'name': 'Sahil Kumar',
      'type': 'Soil Worker',
      'address': 'Nashik, Maharashtra',
      'rating': 4.5,
      'image': 'https://randomuser.me/api/portraits/men/67.jpg',
      'connected': false,
    },
  ];

  // Sample Requests
  final List<Map<String, dynamic>> requests = [
    {
      'name': 'Ramesh Patil',
      'type': 'Civil Contractor',
      'address': 'Pune, Maharashtra',
      'rating': 4.8,
      'image': 'https://randomuser.me/api/portraits/men/31.jpg',
      'status': 'Pending',
    },
    {
      'name': 'Priya Deshmukh',
      'type': 'Plant Care Specialist',
      'address': 'Pune, Maharashtra',
      'rating': 4.7,
      'image': 'https://randomuser.me/api/portraits/women/66.jpg',
      'status': 'Accepted',
    },
    {
      'name': 'Amit Singh',
      'type': 'Electrical Contractor',
      'address': 'Nashik, Maharashtra',
      'rating': 4.5,
      'image': 'https://randomuser.me/api/portraits/men/32.jpg',
      'status': 'Declined',
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialTabIndex;
    _tabController = TabController(length: 4, vsync: this);
    _tabController.index = widget.initialTabIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 🔍 Search Bar
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for contractors, workers, or designs...',
                  prefixIcon: Icon(Icons.search, color: Colors.green.shade800),
                  filled: true,
                  fillColor: Colors.green.shade50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // 🧭 Tabs
            TabBar(
              controller: _tabController,
              labelColor: Colors.green.shade800,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.green.shade700,
              tabs: const [
                Tab(text: "Contractors"),
                Tab(text: "Workers"),
                Tab(text: "My Requests"),
                Tab(text: "Designs"),
              ],
            ),

            // 🧱 Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Contractors
                  ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: contractors.length,
                    itemBuilder: (context, index) {
                      return _buildProfileCard(contractors[index], true);
                    },
                  ),

                  // Workers
                  ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: workers.length,
                    itemBuilder: (context, index) {
                      return _buildProfileCard(workers[index], true);
                    },
                  ),

                  // My Requests
                  ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: requests.length,
                    itemBuilder: (context, index) {
                      return _buildRequestCard(requests[index]);
                    },
                  ),

                  // Designs Tab (Chatbot)
                  _buildDesignChatbot(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Profile Card with Connect Toggle
  Widget _buildProfileCard(Map<String, dynamic> item, bool isConnectable) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 35,
              backgroundImage: NetworkImage(item['image']),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['name'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    item['type'],
                    style: const TextStyle(color: Colors.black54, fontSize: 14),
                  ),
                  Text(
                    item['address'],
                    style: const TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 18),
                      Text(
                        item['rating'].toString(),
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (isConnectable)
                    Row(
                      children: [
                        // Connect / Connected Button
                        StatefulBuilder(
                          builder: (context, setStateSB) {
                            bool connected = item['connected'];
                            return ElevatedButton(
                              onPressed: () {
                                setStateSB(() {
                                  item['connected'] = !item['connected'];
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: connected
                                    ? Colors.white
                                    : Colors.green.shade700,
                                side: connected
                                    ? BorderSide(color: Colors.green.shade700)
                                    : BorderSide.none,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text(
                                connected ? "Connected" : "Connect",
                                style: TextStyle(
                                  color: connected
                                      ? Colors.green.shade700
                                      : Colors.white,
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.green.shade700),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text("Message"),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // My Requests Card
  Widget _buildRequestCard(Map<String, dynamic> item) {
    Color statusColor;
    if (item['status'] == "Pending") {
      statusColor = Colors.orange;
    } else if (item['status'] == "Accepted") {
      statusColor = Colors.green;
    } else {
      statusColor = Colors.red;
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 35,
              backgroundImage: NetworkImage(item['image']),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['name'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    item['type'],
                    style: const TextStyle(color: Colors.black54, fontSize: 14),
                  ),
                  Text(
                    item['address'],
                    style: const TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 18),
                      Text(
                        item['rating'].toString(),
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                item['status'],
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Designs Tab (Chatbot Upload)
  Widget _buildDesignChatbot(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.chat_bubble_outline,
              size: 60,
              color: Colors.green,
            ),
            const SizedBox(height: 10),
            const Text(
              "Upload your land or room photo to get AI-based design suggestions!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                // Upload Image Logic
              },
              icon: const Icon(Icons.upload),
              label: const Text("Upload Image"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
