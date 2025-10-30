// ignore_for_file: file_names
import 'package:async/async.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lansio/services/gemini_service.dart';

class Explorepage extends StatefulWidget {
  final int initialTabIndex;
  const Explorepage({super.key, required this.initialTabIndex});

  @override
  State<Explorepage> createState() => _ExplorepageState();
}

class _ExplorepageState extends State<Explorepage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Your existing lists...
  final List<Map<String, dynamic>> contractors = [
    {
      'name': 'Ramesh Patil',
      'type': 'Civil Contractor',
      'address': 'Pune, Maharashtra',
      'rating': 4.8,
      'image': 'https://randomuser.me/api/portraits/men/31.jpg',
      'connected': false,
    },
  ];

  final List<Map<String, dynamic>> workers = [
    {
      'name': 'Vikas Jadhav',
      'type': 'Plumber',
      'address': 'Kolhapur, Maharashtra',
      'rating': 4.6,
      'image': 'https://randomuser.me/api/portraits/men/55.jpg',
      'connected': false,
    },
  ];

  final List<Map<String, dynamic>> requests = [
    {
      'name': 'Ramesh Patil',
      'type': 'Civil Contractor',
      'address': 'Pune, Maharashtra',
      'rating': 4.8,
      'image': 'https://randomuser.me/api/portraits/men/31.jpg',
      'status': 'Pending',
    },
  ];

  // Search function
  Stream<List<QuerySnapshot>> _searchAll(String query) {
    if (query.isEmpty) return Stream.value([]);

    final contractorsStream = _firestore
        .collection('contractors')
        .where('name', isGreaterThanOrEqualTo: query)
        .where('name', isLessThan: query + 'z')
        .snapshots();

    final workersStream = _firestore
        .collection('workers')
        .where('name', isGreaterThanOrEqualTo: query)
        .where('name', isLessThan: query + 'z')
        .snapshots();

    return StreamZip([contractorsStream, workersStream]);
  }

  @override
  void initState() {
    super.initState();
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
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search for contractors, workers, or designs...',
                  prefixIcon: Icon(Icons.search, color: Colors.green.shade800),
                  filled: true,
                  fillColor: Colors.green.shade50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _searchQuery = '';
                            });
                          },
                        )
                      : null,
                ),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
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
                  // Contractors Tab
                  _searchQuery.isNotEmpty
                      ? _buildSearchResults('contractors')
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: contractors.length,
                          itemBuilder: (context, index) {
                            return _buildProfileCard(contractors[index], true);
                          },
                        ),

                  _searchQuery.isNotEmpty
                      ? _buildSearchResults('workers')
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: workers.length,
                          itemBuilder: (context, index) {
                            return _buildProfileCard(workers[index], true);
                          },
                        ),

                  ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: requests.length,
                    itemBuilder: (context, index) {
                      return _buildRequestCard(requests[index]);
                    },
                  ),

                  _buildDesignChatbot(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults(String collectionType) {
    return StreamBuilder<List<QuerySnapshot>>(
      stream: _searchAll(_searchQuery),
      builder: (context, snapshot) {
        List<QueryDocumentSnapshot> results = [];
        if (snapshot.hasData) {
          if (collectionType == 'contractors') {
            results = snapshot.data![0].docs;
          } else if (collectionType == 'workers') {
            results = snapshot.data![1].docs;
          }
        }

        if (results.isEmpty) {
          return const Center(child: Text('No results found'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: results.length,
          itemBuilder: (context, index) {
            final doc = results[index];
            final data = doc.data() as Map<String, dynamic>;
            return _buildProfileCard(data, true);
          },
        );
      },
    );
  }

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

  //   Widget _buildDesignChatbot(BuildContext context) {
  //     return Center(
  //       child: Padding(
  //         padding: const EdgeInsets.all(16),
  //         child: Column(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             const Icon(
  //               Icons.chat_bubble_outline,
  //               size: 60,
  //               color: Colors.green,
  //             ),
  //             const SizedBox(height: 10),
  //             const Text(
  //               "Upload your land or room photo to get AI-based design suggestions!",
  //               textAlign: TextAlign.center,
  //               style: TextStyle(fontSize: 16, color: Colors.black87),
  //             ),
  //             const SizedBox(height: 20),
  //             ElevatedButton.icon(
  //               onPressed: () {
  //                 // Upload Image Logic
  //               },
  //               icon: const Icon(Icons.upload),
  //               label: const Text("Upload Image"),
  //               style: ElevatedButton.styleFrom(
  //                 backgroundColor: Colors.green.shade700,
  //                 shape: RoundedRectangleBorder(
  //                   borderRadius: BorderRadius.circular(20),
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     );
  //   }

  //   @override
  //   void dispose() {
  //     _searchController.dispose();
  //     _tabController.dispose();
  //     super.dispose();
  //   }
  // }

  Widget _buildDesignChatbot(BuildContext context) {
    final TextEditingController _controller = TextEditingController();
    final GeminiService _geminiService = GeminiService();
    final List<Map<String, String>> _messages = [];
    bool _isLoading = false;

    return StatefulBuilder(
      builder: (context, setState) {
        Future<void> _sendText() async {
          final userMessage = _controller.text.trim();
          if (userMessage.isEmpty) return;

          setState(() {
            _messages.add({"role": "user", "text": userMessage});
            _isLoading = true;
            _controller.clear();
          });

          final reply = await _geminiService.generateText(userMessage);

          setState(() {
            _messages.add({"role": "bot", "text": reply});
            _isLoading = false;
          });
        }

        return Container(
          color: Colors.grey.shade100,
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              const Text(
                "AI Design Assistant 🤖",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final msg = _messages[index];
                    final isUser = msg["role"] == "user";

                    return Align(
                      alignment: isUser
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isUser
                              ? Colors.deepPurpleAccent
                              : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 3,
                              offset: const Offset(1, 1),
                            ),
                          ],
                        ),
                        child: Text(
                          msg["text"] ?? "",
                          style: TextStyle(
                            color: isUser ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: CircularProgressIndicator(),
                ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "Ask AI your decoration or design idea...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.deepPurple),
                    onPressed: _sendText,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
