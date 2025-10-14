// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:lansio/View/User/ExplorePage.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  // Sample contractor posts (newest first)
  final List<Map<String, dynamic>> contractorPosts = [
    {
      "name": "Arjun Patel",
      "profile": "assets/profile.jpg",
      "description": "Modern garden landscape design completed today 🌿✨",
      "media": [
        "assets/project.jpeg",
        "assets/project.jpeg",
        "assets/project.jpeg",
      ],
      "isSaved": false,
    },
    {
      "name": "Riya Builders",
      "profile": "assets/profile.jpg",
      "description": "New villa construction started 🏠",
      "media": ["assets/construction.jpg", "assets/construction.jpg"],
      "isSaved": false,
    },
    {
      "name": "GreenLand Landscaping",
      "profile": "assets/profile.jpeg",
      "description": "Vertical garden project completed successfully! 🌱💧",
      "media": [
        "assets/vertical.jpeg",
        "assets/vertical.jpeg",
        "assets/vertical.jpeg",
        "assets/vertical.jpeg",
      ],
      "isSaved": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECF2EC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    hintText: "Search services, contractors, or workers...",
                    prefixIcon: const Icon(Icons.search),
                  ),
                ),
              ),

              // Hero Image
              Container(
                height: 300,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/homepg.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  alignment: Alignment.center,
                  color: Colors.black.withOpacity(0.3),
                  child: const Text(
                    "Connect, Create,\nGrow your space",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Action Buttons
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildActionCard(
                      Icons.nature,
                      "Find\nContractors",
                      const Color.fromARGB(255, 123, 214, 138),
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                Explorepage(initialTabIndex: 0),
                          ),
                        );
                      },
                    ),
                    _buildActionCard(
                      Icons.construction,
                      "Hire\nWorkers",
                      const Color.fromARGB(255, 194, 155, 155),
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                Explorepage(initialTabIndex: 1),
                          ),
                        );
                      },
                    ),
                    _buildActionCard(
                      Icons.post_add,
                      "Create\nYour Design",
                      const Color.fromARGB(255, 191, 201, 191),
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                Explorepage(initialTabIndex: 3),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Latest Posts Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Text(
                  "Contractor Posts",
                  style: TextStyle(
                    color: Colors.green.shade800,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Contractor Feed
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: contractorPosts.length,
                itemBuilder: (context, index) {
                  final post = contractorPosts[index];
                  return _buildPostCard(post, index);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Action Card Widget
  Widget _buildActionCard(
    IconData icon,
    String title,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,

      child: Container(
        width: 105,
        height: 100,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: Colors.green.shade800),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Post Card Widget (With Save Icon)
  Widget _buildPostCard(Map<String, dynamic> post, int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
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
          // Contractor Info + Save Icon
          ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage(post["profile"])),
            title: Text(
              post["name"],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            trailing: IconButton(
              icon: Icon(
                post["isSaved"]
                    ? Icons.bookmark
                    : Icons.bookmark_border_outlined,
                color: post["isSaved"] ? Colors.green : Colors.grey[700],
              ),
              onPressed: () {
                setState(() {
                  post["isSaved"] = !post["isSaved"];
                });
              },
            ),
          ),

          // Scrollable Media
          SizedBox(
            height: 250,
            child: PageView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: post["media"].length,
              itemBuilder: (context, i) {
                final mediaPath = post["media"][i];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    mediaPath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              },
            ),
          ),

          // Description
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              post["description"],
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
