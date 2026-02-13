import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:async/async.dart';
import 'package:lansio/services/gemini_service.dart';

class Explorepage extends StatefulWidget {
  final int initialTabIndex;

  const Explorepage({super.key, this.initialTabIndex = 0});

  @override
  State<Explorepage> createState() => _ExplorepageState();
}

class _ExplorepageState extends State<Explorepage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.index = widget.initialTabIndex;
  }

  // 🔍 Search function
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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F6F3),
      body: SafeArea(
        child: Column(
          children: [
            // 🌿 Search Bar
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search for contractors or workers...',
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
                    _searchQuery = value.trim();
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
                Tab(text: "Requests"),
                Tab(text: "Designs"),
              ],
            ),

            // 🧱 Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _searchQuery.isNotEmpty
                      ? _buildSearchResults('contractors')
                      : _buildProfilesList('contractors'),

                  _searchQuery.isNotEmpty
                      ? _buildSearchResults('workers')
                      : _buildProfilesList('workers'),

                  _buildRequestsList(),
                  _buildDesignChatbot(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔥 Firestore List
  Widget _buildProfilesList(String collectionName) {
    return StreamBuilder<QuerySnapshot>(
      stream: _firestore.collection(collectionName).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.green),
          );
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text("No profiles found"));
        }

        final profiles = snapshot.data!.docs;

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: profiles.length,
          itemBuilder: (context, index) {
            final profile = profiles[index].data() as Map<String, dynamic>;

            final name = profile['name'] ?? 'Unnamed';
            final email = profile['email'] ?? '';
            final rating = profile['rating']?.toString() ?? '4.5';
            final description =
                profile['aboutUs'] ?? profile['bio'] ?? 'No details available';
            final imageUrl =
                profile['profileImage'] ?? profile['profileUrl'] ?? '';

            return _buildProfileCard(
              name: name,
              email: email,
              rating: rating,
              description: description,
              imageUrl: imageUrl,
            );
          },
        );
      },
    );
  }

  // 🔍 Search Results
  Widget _buildSearchResults(String collectionName) {
    return StreamBuilder<QuerySnapshot>(
      stream: _firestore
          .collection(collectionName)
          .where('name', isGreaterThanOrEqualTo: _searchQuery)
          .where('name', isLessThan: _searchQuery + 'z')
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.green),
          );
        }
        final results = snapshot.data!.docs;
        if (results.isEmpty) {
          return const Center(child: Text("No matching profiles found"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: results.length,
          itemBuilder: (context, index) {
            final profile = results[index].data() as Map<String, dynamic>;
            final name = profile['name'] ?? 'Unnamed';
            final email = profile['email'] ?? '';
            final rating = profile['rating']?.toString() ?? '4.5';
            final description =
                profile['aboutUs'] ?? profile['bio'] ?? 'No details available';
            final imageUrl =
                profile['profileImage'] ?? profile['profileUrl'] ?? '';

            return _buildProfileCard(
              name: name,
              email: email,
              rating: rating,
              description: description,
              imageUrl: imageUrl,
            );
          },
        );
      },
    );
  }

  // 💳 Profile Card UI
  Widget _buildProfileCard({
    required String name,
    required String email,
    required String rating,
    required String description,
    required String imageUrl,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image(
                  image: _getImage(imageUrl),
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 70,
                    height: 70,
                    color: Colors.grey.shade300,
                    child: const Icon(
                      Icons.person,
                      color: Colors.grey,
                      size: 40,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Profile Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      email,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Buttons Row (Smaller & Cleaner)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 34,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.message,
                    size: 16,
                    color: Colors.white,
                  ),
                  label: const Text("Message", style: TextStyle(fontSize: 13)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 72, 152, 76),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 34,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.send, size: 16, color: Colors.white),
                  label: const Text("Request", style: TextStyle(fontSize: 13)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 220, 153, 70),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 18),
                  Text(
                    rating,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  ImageProvider _getImage(String? imageUrl) {
    if (imageUrl != null && imageUrl.isNotEmpty) {
      if (imageUrl.startsWith('http')) {
        return NetworkImage(imageUrl);
      } else if (imageUrl.startsWith('assets/')) {
        return AssetImage(imageUrl);
      }
    }
    return const AssetImage("assets/userprofile.jpeg");
  }

  // 📨 Requests Tab
  Widget _buildRequestsList() {
    return StreamBuilder<QuerySnapshot>(
      stream: _firestore.collection('requests').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final requests = snapshot.data!.docs;

        if (requests.isEmpty) {
          return const Center(child: Text("No requests available"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: requests.length,
          itemBuilder: (context, index) {
            final req = requests[index].data() as Map<String, dynamic>;
            final name = req['name'] ?? 'Unknown';
            final type = req['type'] ?? 'General';
            final status = req['status'] ?? 'Pending';
            final image = req['image'] ?? '';

            Color statusColor;
            if (status == "Pending") {
              statusColor = Colors.orange;
            } else if (status == "Accepted") {
              statusColor = Colors.green;
            } else {
              statusColor = Colors.red;
            }

            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(backgroundImage: NetworkImage(image)),
                title: Text(name),
                subtitle: Text(type),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    status,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // 🎨 Designs Tab
  Widget _buildDesignChatbot(BuildContext context) {
    final TextEditingController controller = TextEditingController();
    final GeminiService geminiService = GeminiService();
    final List<Map<String, String>> messages = [];
    bool isLoading = false;

    return StatefulBuilder(
      builder: (context, setState) {
        Future<void> _sendText() async {
          final userMessage = controller.text.trim();
          if (userMessage.isEmpty) return;

          setState(() {
            messages.add({"role": "user", "text": userMessage});
            isLoading = true;
            controller.clear();
          });

          final reply = await geminiService.generateText(userMessage);

          setState(() {
            messages.add({"role": "bot", "text": reply});
            isLoading = false;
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
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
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
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: CircularProgressIndicator(),
                ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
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

// // ignore_for_file: file_names
// import 'package:async/async.dart';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:lansio/services/gemini_service.dart';

// class Explorepage extends StatefulWidget {
//   final int initialTabIndex;
//   const Explorepage({super.key, required this.initialTabIndex});

//   @override
//   State<Explorepage> createState() => _ExplorepageState();
// }

// class _ExplorepageState extends State<Explorepage>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   final TextEditingController _searchController = TextEditingController();
//   String _searchQuery = '';
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   // Remove the local lists and use Firestore directly
//   final List<Map<String, dynamic>> requests = [
//     {
//       'name': 'Ramesh Patil',
//       'type': 'Civil Contractor',
//       'address': 'Pune, Maharashtra',
//       'rating': 4.8,
//       'image': 'https://randomuser.me/api/portraits/men/31.jpg',
//       'status': 'Pending',
//     },
//   ];

//   // Stream for contractors
//   Stream<QuerySnapshot> get contractorsStream {
//     if (_searchQuery.isNotEmpty) {
//       return _firestore
//           .collection('contractors')
//           .where('name', isGreaterThanOrEqualTo: _searchQuery)
//           .where('name', isLessThan: _searchQuery + 'z')
//           .snapshots();
//     } else {
//       return _firestore.collection('contractors').snapshots();
//     }
//   }

//   // Stream for workers
//   Stream<QuerySnapshot> get workersStream {
//     if (_searchQuery.isNotEmpty) {
//       return _firestore
//           .collection('workers')
//           .where('name', isGreaterThanOrEqualTo: _searchQuery)
//           .where('name', isLessThan: _searchQuery + 'z')
//           .snapshots();
//     } else {
//       return _firestore.collection('workers').snapshots();
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _tabController.index = widget.initialTabIndex;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             // 🔍 Search Bar
//             Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: TextField(
//                 controller: _searchController,
//                 decoration: InputDecoration(
//                   hintText: 'Search for contractors, workers, or designs...',
//                   prefixIcon: Icon(Icons.search, color: Colors.green.shade800),
//                   filled: true,
//                   fillColor: Colors.green.shade50,
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(20),
//                     borderSide: BorderSide.none,
//                   ),
//                   suffixIcon: _searchController.text.isNotEmpty
//                       ? IconButton(
//                           icon: const Icon(Icons.clear),
//                           onPressed: () {
//                             _searchController.clear();
//                             setState(() {
//                               _searchQuery = '';
//                             });
//                           },
//                         )
//                       : null,
//                 ),
//                 onChanged: (value) {
//                   setState(() {
//                     _searchQuery = value;
//                   });
//                 },
//               ),
//             ),

//             // 🧭 Tabs
//             TabBar(
//               controller: _tabController,
//               labelColor: Colors.green.shade800,
//               unselectedLabelColor: Colors.grey,
//               indicatorColor: Colors.green.shade700,
//               tabs: const [
//                 Tab(text: "Contractors"),
//                 Tab(text: "Workers"),
//                 Tab(text: "My Requests"),
//                 Tab(text: "Designs"),
//               ],
//             ),

//             // 🧱 Tab Views
//             Expanded(
//               child: TabBarView(
//                 controller: _tabController,
//                 children: [
//                   // Contractors Tab - Now using real Firestore data
//                   _buildContractorsList(),

//                   // Workers Tab - Now using real Firestore data
//                   _buildWorkersList(),

//                   // My Requests Tab (unchanged)
//                   ListView.builder(
//                     padding: const EdgeInsets.all(12),
//                     itemCount: requests.length,
//                     itemBuilder: (context, index) {
//                       return _buildRequestCard(requests[index]);
//                     },
//                   ),

//                   // Designs Tab (unchanged)
//                   _buildDesignChatbot(context),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Build Contractors List from Firestore
//   Widget _buildContractorsList() {
//     return StreamBuilder<QuerySnapshot>(
//       stream: contractorsStream,
//       builder: (context, snapshot) {
//         if (snapshot.hasError) {
//           return Center(child: Text('Error: ${snapshot.error}'));
//         }

//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//           return const Center(child: Text('No contractors found'));
//         }

//         final contractors = snapshot.data!.docs;

//         return ListView.builder(
//           padding: const EdgeInsets.all(12),
//           itemCount: contractors.length,
//           itemBuilder: (context, index) {
//             final contractor = contractors[index];
//             final data = contractor.data() as Map<String, dynamic>;

//             // Ensure the data structure matches what _buildProfileCard expects
//             final contractorData = {
//               'name': data['name'] ?? 'Unknown',
//               'type': data['type'] ?? 'Contractor',
//               'address': data['address'] ?? 'No address',
//               'rating': (data['rating'] ?? 4.5).toDouble(),
//               'image': data['image'] ?? 'https://via.placeholder.com/150',
//               'connected': data['connected'] ?? false,
//             };

//             return _buildProfileCard(contractorData, true);
//           },
//         );
//       },
//     );
//   }

//   // Build Workers List from Firestore
//   Widget _buildWorkersList() {
//     return StreamBuilder<QuerySnapshot>(
//       stream: workersStream,
//       builder: (context, snapshot) {
//         if (snapshot.hasError) {
//           return Center(child: Text('Error: ${snapshot.error}'));
//         }

//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//           return const Center(child: Text('No workers found'));
//         }

//         final workers = snapshot.data!.docs;

//         return ListView.builder(
//           padding: const EdgeInsets.all(12),
//           itemCount: workers.length,
//           itemBuilder: (context, index) {
//             final worker = workers[index];
//             final data = worker.data() as Map<String, dynamic>;

//             // Ensure the data structure matches what _buildProfileCard expects
//             final workerData = {
//               'name': data['name'] ?? 'Unknown',
//               'type': data['type'] ?? 'Worker',
//               'address': data['address'] ?? 'No address',
//               'rating': (data['rating'] ?? 4.0).toDouble(),
//               'image': data['image'] ?? 'https://via.placeholder.com/150',
//               'connected': data['connected'] ?? false,
//             };

//             return _buildProfileCard(workerData, true);
//           },
//         );
//       },
//     );
//   }

//   // Your existing _buildProfileCard method (unchanged)
//   Widget _buildProfileCard(Map<String, dynamic> item, bool isConnectable) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       margin: const EdgeInsets.only(bottom: 12),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CircleAvatar(
//               radius: 35,
//               backgroundImage: NetworkImage(item['image']),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     item['name'],
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     item['type'],
//                     style: const TextStyle(color: Colors.black54, fontSize: 14),
//                   ),
//                   Text(
//                     item['address'],
//                     style: const TextStyle(color: Colors.black54, fontSize: 13),
//                   ),
//                   const SizedBox(height: 5),
//                   Row(
//                     children: [
//                       Icon(Icons.star, color: Colors.amber, size: 18),
//                       Text(
//                         item['rating'].toString(),
//                         style: const TextStyle(color: Colors.black54),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   if (isConnectable)
//                     Row(
//                       children: [
//                         // Connect / Connected Button
//                         StatefulBuilder(
//                           builder: (context, setStateSB) {
//                             bool connected = item['connected'];
//                             return ElevatedButton(
//                               onPressed: () {
//                                 setStateSB(() {
//                                   item['connected'] = !item['connected'];
//                                 });
//                                 // You can also update Firestore here if needed
//                                 _updateConnectionStatus(
//                                   item['id'],
//                                   !connected,
//                                   item['type'],
//                                 );
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: connected
//                                     ? Colors.white
//                                     : Colors.green.shade700,
//                                 side: connected
//                                     ? BorderSide(color: Colors.green.shade700)
//                                     : BorderSide.none,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                               ),
//                               child: Text(
//                                 connected ? "Connected" : "Connect",
//                                 style: TextStyle(
//                                   color: connected
//                                       ? Colors.green.shade700
//                                       : Colors.white,
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                         const SizedBox(width: 8),
//                         OutlinedButton(
//                           onPressed: () {},
//                           style: OutlinedButton.styleFrom(
//                             side: BorderSide(color: Colors.green.shade700),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                           child: const Text("Message"),
//                         ),
//                       ],
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Helper method to update connection status in Firestore
//   void _updateConnectionStatus(String? id, bool connected, String type) {
//     if (id == null) return;

//     final collection = type.toLowerCase().contains('contractor')
//         ? 'contractors'
//         : 'workers';

//     _firestore.collection(collection).doc(id).update({
//       'connected': connected,
//       'updatedAt': FieldValue.serverTimestamp(),
//     });
//   }

//   // Your existing _buildRequestCard method (unchanged)
//   Widget _buildRequestCard(Map<String, dynamic> item) {
//     Color statusColor;
//     if (item['status'] == "Pending") {
//       statusColor = Colors.orange;
//     } else if (item['status'] == "Accepted") {
//       statusColor = Colors.green;
//     } else {
//       statusColor = Colors.red;
//     }

//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       elevation: 3,
//       margin: const EdgeInsets.only(bottom: 12),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Row(
//           children: [
//             CircleAvatar(
//               radius: 35,
//               backgroundImage: NetworkImage(item['image']),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     item['name'],
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     item['type'],
//                     style: const TextStyle(color: Colors.black54, fontSize: 14),
//                   ),
//                   Text(
//                     item['address'],
//                     style: const TextStyle(color: Colors.black54, fontSize: 13),
//                   ),
//                   const SizedBox(height: 5),
//                   Row(
//                     children: [
//                       Icon(Icons.star, color: Colors.amber, size: 18),
//                       Text(
//                         item['rating'].toString(),
//                         style: const TextStyle(color: Colors.black54),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//               decoration: BoxDecoration(
//                 color: statusColor,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Text(
//                 item['status'],
//                 style: const TextStyle(color: Colors.white),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Your existing _buildDesignChatbot method (unchanged)
//   Widget _buildDesignChatbot(BuildContext context) {
//     final TextEditingController _controller = TextEditingController();
//     final GeminiService _geminiService = GeminiService();
//     final List<Map<String, String>> _messages = [];
//     bool _isLoading = false;

//     return StatefulBuilder(
//       builder: (context, setState) {
//         Future<void> _sendText() async {
//           final userMessage = _controller.text.trim();
//           if (userMessage.isEmpty) return;

//           setState(() {
//             _messages.add({"role": "user", "text": userMessage});
//             _isLoading = true;
//             _controller.clear();
//           });

//           final reply = await _geminiService.generateText(userMessage);

//           setState(() {
//             _messages.add({"role": "bot", "text": reply});
//             _isLoading = false;
//           });
//         }

//         return Container(
//           color: Colors.grey.shade100,
//           padding: const EdgeInsets.all(12),
//           child: Column(
//             children: [
//               const Text(
//                 "AI Design Assistant 🤖",
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple,
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Expanded(
//                 child: ListView.builder(
//                   padding: const EdgeInsets.all(8),
//                   itemCount: _messages.length,
//                   itemBuilder: (context, index) {
//                     final msg = _messages[index];
//                     final isUser = msg["role"] == "user";

//                     return Align(
//                       alignment: isUser
//                           ? Alignment.centerRight
//                           : Alignment.centerLeft,
//                       child: Container(
//                         margin: const EdgeInsets.symmetric(vertical: 6),
//                         padding: const EdgeInsets.all(10),
//                         decoration: BoxDecoration(
//                           color: isUser
//                               ? Colors.deepPurpleAccent
//                               : Colors.white,
//                           borderRadius: BorderRadius.circular(14),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black12,
//                               blurRadius: 3,
//                               offset: const Offset(1, 1),
//                             ),
//                           ],
//                         ),
//                         child: Text(
//                           msg["text"] ?? "",
//                           style: TextStyle(
//                             color: isUser ? Colors.white : Colors.black87,
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               if (_isLoading)
//                 const Padding(
//                   padding: EdgeInsets.all(8),
//                   child: CircularProgressIndicator(),
//                 ),
//               Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       controller: _controller,
//                       decoration: InputDecoration(
//                         hintText: "Ask AI your decoration or design idea...",
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.send, color: Colors.deepPurple),
//                     onPressed: _sendText,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     _tabController.dispose();
//     super.dispose();
//   }
// }
