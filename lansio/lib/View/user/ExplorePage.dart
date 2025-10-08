// // // // // // // ignore_for_file: file_names

// // // // // // import 'package:flutter/material.dart';

// // // // // // class Explorepage extends StatefulWidget {
// // // // // //   const Explorepage({super.key});

// // // // // //   @override
// // // // // //   State<Explorepage> createState() => _ExplorepageState();
// // // // // // }

// // // // // // class _ExplorepageState extends State<Explorepage> {
// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Scaffold();
// // // // // //   }
// // // // // // }

// // // // // import 'package:flutter/material.dart';

// // // // // class Explorepage extends StatefulWidget {
// // // // //   const Explorepage({Key? key}) : super(key: key);

// // // // //   @override
// // // // //   State<Explorepage> createState() => _LansioExplorePageState();
// // // // // }

// // // // // class _LansioExplorePageState extends State<Explorepage> {
// // // // //   final TextEditingController _searchCtrl = TextEditingController();
// // // // //   int _selectedFilterIndex = 0;
// // // // //   int _bottomNavIndex = 1; // Explore tab active by default
// // // // //   final List<String> filterTabs = [
// // // // //     'All',
// // // // //     'Contractors',
// // // // //     'Workers',
// // // // //     'Nearby',
// // // // //     'Top Rated'
// // // // //   ];

// // // // //   // Example data (replace with your Firestore / API)
// // // // //   final List<Map<String, String>> featured = [
// // // // //     {
// // // // //       'name': 'GreenScapes',
// // // // //       'role': 'Contractor',
// // // // //       'location': 'Pune',
// // // // //       'rating': '4.8'
// // // // //     },
// // // // //     {
// // // // //       'name': 'LawnPros',
// // // // //       'role': 'Worker',
// // // // //       'location': 'Mumbai',
// // // // //       'rating': '4.6'
// // // // //     },
// // // // //     {
// // // // //       'name': 'GardenCraft',
// // // // //       'role': 'Contractor',
// // // // //       'location': 'Pune',
// // // // //       'rating': '4.9'
// // // // //     }
// // // // //   ];

// // // // //   final List<Map<String, String>> categories = [
// // // // //     {'title': 'Gardening', 'icon': '🌿'},
// // // // //     {'title': 'Lawn Care', 'icon': '🌱'},
// // // // //     {'title': 'Hardscaping', 'icon': '🧱'},
// // // // //     {'title': 'Irrigation', 'icon': '💧'},
// // // // //     {'title': 'Tree Care', 'icon': '🌳'},
// // // // //     {'title': 'Pavers', 'icon': '🪨'},
// // // // //   ];

// // // // //   final List<Map<String, String>> trending = List.generate(6, (i) {
// // // // //     return {
// // // // //       'title': 'Project ${i + 1}',
// // // // //       'location': 'Area ${i + 1}',
// // // // //       'budget': '₹${(i + 1) * 5000}',
// // // // //       'details': 'Need help with landscaping and planting'
// // // // //     };
// // // // //   });

// // // // //   // Colors from your theme
// // // // //   final Color faintGreen = const Color(0xFFE6F4E6);
// // // // //   final Color softGreen = const Color(0xFFA8E6CF);
// // // // //   final Color primaryGreen = const Color(0xFF6BBF59);
// // // // //   final Color darkGreen = const Color(0xFF3F8A3F);
// // // // //   final Color beige = const Color(0xFFF4F4E1);

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Scaffold(
// // // // //       backgroundColor: faintGreen,
// // // // //       // Use a gradient background container so status bar area matches
// // // // //       body: Container(
// // // // //         decoration: BoxDecoration(
// // // // //           gradient: LinearGradient(
// // // // //             colors: [faintGreen, softGreen],
// // // // //             begin: Alignment.topCenter,
// // // // //             end: Alignment.bottomCenter,
// // // // //           ),
// // // // //         ),
// // // // //         child: SafeArea(
// // // // //           child: Column(
// // // // //             children: [
// // // // //               _buildHeader(context),
// // // // //               const SizedBox(height: 8),
// // // // //               _buildSearchAndFilters(context),
// // // // //               const SizedBox(height: 12),
// // // // //               Expanded(
// // // // //                 child: _buildMainContent(context),
// // // // //               ),
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //       floatingActionButton: _buildFloatingActions(),
// // // // //       bottomNavigationBar: _buildBottomNav(),
// // // // //     );
// // // // //   }

// // // // //   Widget _buildHeader(BuildContext context) {
// // // // //     return Padding(
// // // // //       padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6),
// // // // //       child: Row(
// // // // //         children: [
// // // // //           GestureDetector(
// // // // //             onTap: () {
// // // // //               // go to profile
// // // // //             },
// // // // //             child: CircleAvatar(
// // // // //               radius: 20,
// // // // //               backgroundColor: Colors.white,
// // // // //               child: const Icon(Icons.person, color: Colors.grey),
// // // // //             ),
// // // // //           ),
// // // // //           const SizedBox(width: 12),
// // // // //           const Expanded(
// // // // //             child: Center(
// // // // //               child: Text(
// // // // //                 'Explore',
// // // // //                 style: TextStyle(
// // // // //                   fontSize: 20,
// // // // //                   fontWeight: FontWeight.w600,
// // // // //                 ),
// // // // //               ),
// // // // //             ),
// // // // //           ),
// // // // //           IconButton(
// // // // //             icon: const Icon(Icons.notifications_none),
// // // // //             onPressed: () {
// // // // //               // open notifications
// // // // //             },
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _buildSearchAndFilters(BuildContext context) {
// // // // //     return Padding(
// // // // //       padding: const EdgeInsets.symmetric(horizontal: 14.0),
// // // // //       child: Column(
// // // // //         children: [
// // // // //           // Search bar
// // // // //           Row(
// // // // //             children: [
// // // // //               Expanded(
// // // // //                 child: Container(
// // // // //                   height: 48,
// // // // //                   decoration: BoxDecoration(
// // // // //                     color: Colors.white,
// // // // //                     borderRadius: BorderRadius.circular(12),
// // // // //                     boxShadow: const [
// // // // //                       BoxShadow(
// // // // //                         color: Color.fromRGBO(0, 0, 0, 0.06),
// // // // //                         offset: Offset(0, 4),
// // // // //                         blurRadius: 8,
// // // // //                       )
// // // // //                     ],
// // // // //                   ),
// // // // //                   child: TextField(
// // // // //                     controller: _searchCtrl,
// // // // //                     decoration: InputDecoration(
// // // // //                       hintText: 'Search contractors, workers, or projects...',
// // // // //                       prefixIcon: const Icon(Icons.search),
// // // // //                       border: InputBorder.none,
// // // // //                       contentPadding: const EdgeInsets.symmetric(vertical: 14),
// // // // //                     ),
// // // // //                   ),
// // // // //                 ),
// // // // //               ),
// // // // //               const SizedBox(width: 10),
// // // // //               Container(
// // // // //                 height: 48,
// // // // //                 width: 48,
// // // // //                 decoration: BoxDecoration(
// // // // //                   color: Colors.white,
// // // // //                   borderRadius: BorderRadius.circular(12),
// // // // //                   boxShadow: const [
// // // // //                     BoxShadow(
// // // // //                       color: Color.fromRGBO(0, 0, 0, 0.06),
// // // // //                       offset: Offset(0, 4),
// // // // //                       blurRadius: 8,
// // // // //                     )
// // // // //                   ],
// // // // //                 ),
// // // // //                 child: IconButton(
// // // // //                   icon: const Icon(Icons.filter_alt_outlined),
// // // // //                   onPressed: () {
// // // // //                     // open advanced filters
// // // // //                   },
// // // // //                 ),
// // // // //               ),
// // // // //             ],
// // // // //           ),

// // // // //           const SizedBox(height: 10),

// // // // //           // Filter tabs
// // // // //           SizedBox(
// // // // //             height: 36,
// // // // //             child: ListView.separated(
// // // // //               scrollDirection: Axis.horizontal,
// // // // //               padding: const EdgeInsets.symmetric(horizontal: 2),
// // // // //               itemBuilder: (ctx, index) {
// // // // //                 final selected = index == _selectedFilterIndex;
// // // // //                 return GestureDetector(
// // // // //                   onTap: () {
// // // // //                     setState(() {
// // // // //                       _selectedFilterIndex = index;
// // // // //                     });
// // // // //                   },
// // // // //                   child: AnimatedContainer(
// // // // //                     duration: const Duration(milliseconds: 180),
// // // // //                     padding: const EdgeInsets.symmetric(horizontal: 14),
// // // // //                     alignment: Alignment.center,
// // // // //                     decoration: BoxDecoration(
// // // // //                       color: selected ? primaryGreen : Colors.white,
// // // // //                       borderRadius: BorderRadius.circular(20),
// // // // //                       border: Border.all(
// // // // //                         color: selected ? primaryGreen : Colors.white,
// // // // //                       ),
// // // // //                       boxShadow: selected
// // // // //                           ? [
// // // // //                               BoxShadow(
// // // // //                                 color: primaryGreen.withOpacity(0.18),
// // // // //                                 blurRadius: 12,
// // // // //                                 offset: const Offset(0, 6),
// // // // //                               )
// // // // //                             ]
// // // // //                           : [
// // // // //                               const BoxShadow(
// // // // //                                   color: Color.fromRGBO(0, 0, 0, 0.03),
// // // // //                                   blurRadius: 6,
// // // // //                                   offset: Offset(0, 4))
// // // // //                             ],
// // // // //                     ),
// // // // //                     child: Text(
// // // // //                       filterTabs[index],
// // // // //                       style: TextStyle(
// // // // //                         color: selected ? Colors.white : darkGreen,
// // // // //                         fontWeight: FontWeight.w600,
// // // // //                       ),
// // // // //                     ),
// // // // //                   ),
// // // // //                 );
// // // // //               },
// // // // //               separatorBuilder: (_, __) => const SizedBox(width: 8),
// // // // //               itemCount: filterTabs.length,
// // // // //             ),
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _buildMainContent(BuildContext context) {
// // // // //     return RefreshIndicator(
// // // // //       onRefresh: () async {
// // // // //         // refresh content from backend
// // // // //         await Future.delayed(const Duration(milliseconds: 700));
// // // // //       },
// // // // //       child: ListView(
// // // // //         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
// // // // //         children: [
// // // // //           _buildFeaturedCarousel(),
// // // // //           const SizedBox(height: 14),
// // // // //           _buildCategoriesGrid(),
// // // // //           const SizedBox(height: 14),
// // // // //           _buildTrendingHeader(),
// // // // //           const SizedBox(height: 8),
// // // // //           ...trending.map((t) => _buildTrendingCard(t)).toList(),
// // // // //           const SizedBox(height: 18),
// // // // //           _buildMapPreview(),
// // // // //           const SizedBox(height: 90), // padding for FAB/bottom nav
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _buildFeaturedCarousel() {
// // // // //     return SizedBox(
// // // // //       height: 136,
// // // // //       child: PageView.builder(
// // // // //         controller: PageController(viewportFraction: 0.86),
// // // // //         itemCount: featured.length,
// // // // //         itemBuilder: (ctx, i) {
// // // // //           final item = featured[i];
// // // // //           return Padding(
// // // // //             padding: const EdgeInsets.only(right: 12.0),
// // // // //             child: Container(
// // // // //               decoration: BoxDecoration(
// // // // //                 color: Colors.white,
// // // // //                 borderRadius: BorderRadius.circular(14),
// // // // //                 boxShadow: const [
// // // // //                   BoxShadow(
// // // // //                     color: Color.fromRGBO(0, 0, 0, 0.06),
// // // // //                     blurRadius: 12,
// // // // //                     offset: Offset(0, 8),
// // // // //                   )
// // // // //                 ],
// // // // //               ),
// // // // //               padding: const EdgeInsets.all(12),
// // // // //               child: Row(
// // // // //                 children: [
// // // // //                   CircleAvatar(
// // // // //                     radius: 28,
// // // // //                     backgroundColor: softGreen,
// // // // //                     child: Text(
// // // // //                       item['name']!.substring(0, 1),
// // // // //                       style: const TextStyle(
// // // // //                           color: Colors.white, fontWeight: FontWeight.w700),
// // // // //                     ),
// // // // //                   ),
// // // // //                   const SizedBox(width: 12),
// // // // //                   Expanded(
// // // // //                     child: Column(
// // // // //                       crossAxisAlignment: CrossAxisAlignment.start,
// // // // //                       mainAxisAlignment: MainAxisAlignment.center,
// // // // //                       children: [
// // // // //                         Text(item['name'] ?? '',
// // // // //                             style: const TextStyle(
// // // // //                                 fontWeight: FontWeight.w700, fontSize: 16)),
// // // // //                         const SizedBox(height: 6),
// // // // //                         Row(
// // // // //                           children: [
// // // // //                             Icon(Icons.location_on, size: 14, color: darkGreen),
// // // // //                             const SizedBox(width: 4),
// // // // //                             Text(item['location'] ?? '',
// // // // //                                 style: TextStyle(color: darkGreen)),
// // // // //                             const SizedBox(width: 10),
// // // // //                             Icon(Icons.star, size: 14, color: Colors.amber),
// // // // //                             const SizedBox(width: 4),
// // // // //                             Text(item['rating'] ?? '',
// // // // //                                 style: const TextStyle(fontWeight: FontWeight.w600))
// // // // //                           ],
// // // // //                         ),
// // // // //                       ],
// // // // //                     ),
// // // // //                   ),
// // // // //                   ElevatedButton(
// // // // //                     onPressed: () {},
// // // // //                     style: ElevatedButton.styleFrom(
// // // // //                       backgroundColor: primaryGreen,
// // // // //                       shape: RoundedRectangleBorder(
// // // // //                           borderRadius: BorderRadius.circular(10)),
// // // // //                     ),
// // // // //                     child: const Text('View'),
// // // // //                   )
// // // // //                 ],
// // // // //               ),
// // // // //             ),
// // // // //           );
// // // // //         },
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _buildCategoriesGrid() {
// // // // //     return Column(
// // // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // // //       children: [
// // // // //         const Padding(
// // // // //           padding: EdgeInsets.symmetric(horizontal: 2.0),
// // // // //           child: Text('Categories',
// // // // //               style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
// // // // //         ),
// // // // //         const SizedBox(height: 8),
// // // // //         GridView.builder(
// // // // //           physics: const NeverScrollableScrollPhysics(),
// // // // //           shrinkWrap: true,
// // // // //           itemCount: categories.length,
// // // // //           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// // // // //             crossAxisCount: 3,
// // // // //             childAspectRatio: 1.05,
// // // // //             crossAxisSpacing: 10,
// // // // //             mainAxisSpacing: 10,
// // // // //           ),
// // // // //           itemBuilder: (ctx, i) {
// // // // //             final cat = categories[i];
// // // // //             return GestureDetector(
// // // // //               onTap: () {
// // // // //                 // filter by category
// // // // //               },
// // // // //               child: Container(
// // // // //                 decoration: BoxDecoration(
// // // // //                   color: Colors.white,
// // // // //                   borderRadius: BorderRadius.circular(12),
// // // // //                   boxShadow: const [
// // // // //                     BoxShadow(
// // // // //                       color: Color.fromRGBO(0, 0, 0, 0.04),
// // // // //                       blurRadius: 10,
// // // // //                       offset: Offset(0, 6),
// // // // //                     )
// // // // //                   ],
// // // // //                 ),
// // // // //                 padding: const EdgeInsets.all(12),
// // // // //                 child: Column(
// // // // //                   mainAxisAlignment: MainAxisAlignment.center,
// // // // //                   children: [
// // // // //                     Text(cat['icon'] ?? '', style: const TextStyle(fontSize: 22)),
// // // // //                     const SizedBox(height: 8),
// // // // //                     Text(cat['title'] ?? '',
// // // // //                         style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
// // // // //                         textAlign: TextAlign.center),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),
// // // // //             );
// // // // //           },
// // // // //         ),
// // // // //       ],
// // // // //     );
// // // // //   }

// // // // //   Widget _buildTrendingHeader() {
// // // // //     return Row(
// // // // //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // // //       children: [
// // // // //         const Text('Trending Projects',
// // // // //             style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
// // // // //         TextButton(
// // // // //           onPressed: () {},
// // // // //           child: Text('See all',
// // // // //               style: TextStyle(color: primaryGreen, fontWeight: FontWeight.w600)),
// // // // //         )
// // // // //       ],
// // // // //     );
// // // // //   }

// // // // //   Widget _buildTrendingCard(Map<String, String> data) {
// // // // //     return Container(
// // // // //       margin: const EdgeInsets.symmetric(vertical: 8),
// // // // //       decoration: BoxDecoration(
// // // // //         color: Colors.white,
// // // // //         borderRadius: BorderRadius.circular(12),
// // // // //         boxShadow: const [
// // // // //           BoxShadow(
// // // // //             color: Color.fromRGBO(0, 0, 0, 0.04),
// // // // //             blurRadius: 10,
// // // // //             offset: Offset(0, 6),
// // // // //           )
// // // // //         ],
// // // // //       ),
// // // // //       child: ListTile(
// // // // //         contentPadding:
// // // // //             const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
// // // // //         leading: CircleAvatar(
// // // // //           radius: 26,
// // // // //           backgroundColor: softGreen,
// // // // //           child: const Icon(Icons.work, color: Colors.white),
// // // // //         ),
// // // // //         title: Text(data['title'] ?? '',
// // // // //             style: const TextStyle(fontWeight: FontWeight.w700)),
// // // // //         subtitle: Column(
// // // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // // //           children: [
// // // // //             const SizedBox(height: 6),
// // // // //             Text(data['details'] ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
// // // // //             const SizedBox(height: 6),
// // // // //             Row(
// // // // //               children: [
// // // // //                 Icon(Icons.location_on, size: 14, color: darkGreen),
// // // // //                 const SizedBox(width: 4),
// // // // //                 Text(data['location'] ?? '', style: TextStyle(color: darkGreen)),
// // // // //                 const SizedBox(width: 12),
// // // // //                 const Icon(Icons.monetization_on, size: 14, color: Colors.orange),
// // // // //                 const SizedBox(width: 4),
// // // // //                 Text(data['budget'] ?? ''),
// // // // //               ],
// // // // //             )
// // // // //           ],
// // // // //         ),
// // // // //         trailing: ElevatedButton(
// // // // //           onPressed: () {},
// // // // //           style: ElevatedButton.styleFrom(
// // // // //             backgroundColor: primaryGreen,
// // // // //             shape:
// // // // //                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
// // // // //           ),
// // // // //           child: const Text('Request'),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   Widget _buildMapPreview() {
// // // // //     return Column(
// // // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // // //       children: [
// // // // //         const Text('Nearby on Map',
// // // // //             style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
// // // // //         const SizedBox(height: 8),
// // // // //         Container(
// // // // //           height: 160,
// // // // //           decoration: BoxDecoration(
// // // // //             color: Colors.white,
// // // // //             borderRadius: BorderRadius.circular(12),
// // // // //             boxShadow: const [
// // // // //               BoxShadow(
// // // // //                 color: Color.fromRGBO(0, 0, 0, 0.06),
// // // // //                 blurRadius: 12,
// // // // //                 offset: Offset(0, 8),
// // // // //               )
// // // // //             ],
// // // // //           ),
// // // // //           child: Stack(
// // // // //             children: [
// // // // //               // placeholder for map
// // // // //               Center(
// // // // //                 child: Icon(
// // // // //                   Icons.map,
// // // // //                   size: 64,
// // // // //                   color: softGreen,
// // // // //                 ),
// // // // //               ),
// // // // //               Positioned(
// // // // //                 right: 12,
// // // // //                 top: 12,
// // // // //                 child: FloatingActionButton(
// // // // //                   onPressed: () {
// // // // //                     // open full map
// // // // //                   },
// // // // //                   mini: true,
// // // // //                   backgroundColor: Colors.white,
// // // // //                   child: const Icon(Icons.fullscreen, color: Colors.black54),
// // // // //                 ),
// // // // //               )
// // // // //             ],
// // // // //           ),
// // // // //         )
// // // // //       ],
// // // // //     );
// // // // //   }

// // // // //   Widget _buildFloatingActions() {
// // // // //     return Column(
// // // // //       mainAxisSize: MainAxisSize.min,
// // // // //       children: [
// // // // //         // Secondary action
// // // // //         Container(
// // // // //           margin: const EdgeInsets.only(bottom: 8),
// // // // //           child: FloatingActionButton(
// // // // //             heroTag: 'post',
// // // // //             onPressed: () {
// // // // //               // Post a project
// // // // //             },
// // // // //             mini: true,
// // // // //             backgroundColor: Colors.white,
// // // // //             child: Icon(Icons.post_add, color: primaryGreen),
// // // // //           ),
// // // // //         ),
// // // // //         // Primary action
// // // // //         FloatingActionButton(
// // // // //           heroTag: 'request',
// // // // //           onPressed: () {
// // // // //             // Request a worker/contractor
// // // // //           },
// // // // //           backgroundColor: primaryGreen,
// // // // //           child: const Icon(Icons.add, color: Colors.white),
// // // // //         ),
// // // // //       ],
// // // // //     );
// // // // //   }

// // // // //   Widget _buildBottomNav() {
// // // // //     return BottomNavigationBar(
// // // // //       currentIndex: _bottomNavIndex,
// // // // //       onTap: (i) {
// // // // //         setState(() {
// // // // //           _bottomNavIndex = i;
// // // // //           // handle navigation
// // // // //         });
// // // // //       },
// // // // //       backgroundColor: Colors.white,
// // // // //       selectedItemColor: primaryGreen,
// // // // //       unselectedItemColor: Colors.grey[600],
// // // // //       items: const [
// // // // //         BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
// // // // //         BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
// // // // //         BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Messages'),
// // // // //         BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Requests'),
// // // // //         BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
// // // // //       ],
// // // // //     );
// // // // //   }

// // // // //   @override
// // // // //   void dispose() {
// // // // //     _searchCtrl.dispose();
// // // // //     super.dispose();
// // // // //   }
// // // // // }

// // // // // ignore_for_file: file_names
// // // // import 'package:flutter/material.dart';

// // // // class Explorepage extends StatelessWidget {
// // // //   const Explorepage({super.key});

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       backgroundColor: Colors.white, // plain white background
// // // //       body: Padding(
// // // //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
// // // //         child: Column(
// // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // //           children: [
// // // //             // 🔍 Search Bar
// // // //             Container(
// // // //               decoration: BoxDecoration(
// // // //                 color: Colors.green.shade50,
// // // //                 borderRadius: BorderRadius.circular(15),
// // // //                 boxShadow: [
// // // //                   BoxShadow(
// // // //                     color: Colors.grey.withOpacity(0.2),
// // // //                     blurRadius: 6,
// // // //                     offset: const Offset(0, 3),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //               child: TextField(
// // // //                 decoration: InputDecoration(
// // // //                   prefixIcon: const Icon(Icons.search, color: Colors.green),
// // // //                   hintText: "Search Contractors, Workers, or Projects...",
// // // //                   hintStyle: TextStyle(
// // // //                     color: Colors.grey.shade600,
// // // //                     fontSize: 15,
// // // //                   ),
// // // //                   border: InputBorder.none,
// // // //                   contentPadding:
// // // //                       const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
// // // //                 ),
// // // //               ),
// // // //             ),

// // // //             const SizedBox(height: 20),

// // // //             // Optional: Add a title for sections later
// // // //             Text(
// // // //               "Explore Projects & People",
// // // //               style: TextStyle(
// // // //                 fontSize: 18,
// // // //                 fontWeight: FontWeight.w600,
// // // //                 color: Colors.green.shade700,
// // // //               ),
// // // //             ),

// // // //             const SizedBox(height: 10),

// // // //             // Placeholder content for now
// // // //             Expanded(
// // // //               child: Center(
// // // //                 child: Text(
// // // //                   "Start exploring Lansio’s network of Contractors and Workers 🌱",
// // // //                   textAlign: TextAlign.center,
// // // //                   style: TextStyle(
// // // //                     color: Colors.grey.shade600,
// // // //                     fontSize: 15,
// // // //                     fontWeight: FontWeight.w500,
// // // //                   ),
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }


// // // // ignore_for_file: file_names
// // // import 'package:flutter/material.dart';

// // // class Explorepage extends StatefulWidget {
// // //   const Explorepage({super.key});

// // //   @override
// // //   State<Explorepage> createState() => _ExplorepageState();
// // // }

// // // class _ExplorepageState extends State<Explorepage>
// // //     with SingleTickerProviderStateMixin {
// // //   late TabController _tabController;

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _tabController = TabController(length: 4, vsync: this);
// // //   }

// // //   @override
// // //   void dispose() {
// // //     _tabController.dispose();
// // //     super.dispose();
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: Colors.white, // plain white background
// // //       body: Padding(
// // //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
// // //         child: Column(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [
// // //             // 🔍 Search Bar
// // //             Container(
// // //               decoration: BoxDecoration(
// // //                 color: Colors.green.shade50,
// // //                 borderRadius: BorderRadius.circular(15),
// // //                 boxShadow: [
// // //                   BoxShadow(
// // //                     color: Colors.grey.withOpacity(0.2),
// // //                     blurRadius: 6,
// // //                     offset: const Offset(0, 3),
// // //                   ),
// // //                 ],
// // //               ),
// // //               child: TextField(
// // //                 decoration: InputDecoration(
// // //                   prefixIcon: const Icon(Icons.search, color: Colors.green),
// // //                   hintText: "Search Contractors, Workers, or Projects...",
// // //                   hintStyle: TextStyle(
// // //                     color: Colors.grey.shade600,
// // //                     fontSize: 15,
// // //                   ),
// // //                   border: InputBorder.none,
// // //                   contentPadding:
// // //                       const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
// // //                 ),
// // //               ),
// // //             ),

// // //             const SizedBox(height: 15),

// // //             // 🌿 TabBar Section
// // //             Container(
// // //               decoration: BoxDecoration(
// // //                 color: Colors.green.shade100.withOpacity(0.4),
// // //                 borderRadius: BorderRadius.circular(25),
// // //               ),
// // //               child: TabBar(
// // //                 controller: _tabController,
// // //                 labelColor: Colors.white,
// // //                 unselectedLabelColor: Colors.green.shade700,
// // //                 indicator: BoxDecoration(
// // //                   borderRadius: BorderRadius.circular(25),
// // //                   gradient: const LinearGradient(
// // //                     colors: [
// // //                       Color.fromARGB(255, 122, 192, 122),
// // //                       Color.fromARGB(255, 59, 126, 59),
// // //                     ],
// // //                   ),
// // //                 ),
// // //                 labelStyle: const TextStyle(
// // //                   fontWeight: FontWeight.w600,
// // //                   fontSize: 14,
// // //                 ),
// // //                 tabs: const [
// // //                   Tab(text: "Contractors"),
// // //                   Tab(text: "Workers"),
// // //                   Tab(text: "MyRequests"),
// // //                   Tab(text: "Designs"),
// // //                 ],
// // //               ),
// // //             ),

// // //             const SizedBox(height: 20),

// // //             // 🧩 TabBarView Content
// // //             Expanded(
// // //               child: TabBarView(
// // //                 controller: _tabController,
// // //                 children: [
// // //                   _buildPlaceholder("Contractors"),
// // //                   _buildPlaceholder("Workers"),
// // //                   _buildPlaceholder("My Requests"),
// // //                   _buildPlaceholder("Designs"),
// // //                 ],
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildPlaceholder(String title) {
// // //     return Center(
// // //       child: Text(
// // //         "Explore $title here 🌿",
// // //         style: TextStyle(
// // //           fontSize: 16,
// // //           color: Colors.grey.shade700,
// // //           fontWeight: FontWeight.w500,
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }


// // // ignore_for_file: file_names
// // import 'package:flutter/material.dart';

// // class Explorepage extends StatefulWidget {
// //   const Explorepage({super.key});

// //   @override
// //   State<Explorepage> createState() => _ExplorepageState();
// // }

// // class _ExplorepageState extends State<Explorepage>
// //     with SingleTickerProviderStateMixin {
// //   late TabController _tabController;

// //   final List<Map<String, dynamic>> contractors = [
// //     {
// //       'name': 'Rajesh Patil',
// //       'type': 'Landscape Designer',
// //       'address': 'Pune, Maharashtra',
// //       'rating': 4.8,
// //       'image': 'https://randomuser.me/api/portraits/men/31.jpg',
// //     },
// //     {
// //       'name': 'Anjali Sharma',
// //       'type': 'Garden Architect',
// //       'address': 'Mumbai, Maharashtra',
// //       'rating': 4.6,
// //       'image': 'https://randomuser.me/api/portraits/women/44.jpg',
// //     },
// //   ];

// //   final List<Map<String, dynamic>> workers = [
// //     {
// //       'name': 'Suresh Kumar',
// //       'type': 'Soil Worker',
// //       'address': 'Nashik, Maharashtra',
// //       'rating': 4.5,
// //       'image': 'https://randomuser.me/api/portraits/men/55.jpg',
// //     },
// //     {
// //       'name': 'Priya Deshmukh',
// //       'type': 'Plant Care Specialist',
// //       'address': 'Kolhapur, Maharashtra',
// //       'rating': 4.7,
// //       'image': 'https://randomuser.me/api/portraits/women/66.jpg',
// //     },
// //   ];

// //   @override
// //   void initState() {
// //     super.initState();
// //     _tabController = TabController(length: 4, vsync: this);
// //   }

// //   @override
// //   void dispose() {
// //     _tabController.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // 🔍 Search Bar
// //             Container(
// //               decoration: BoxDecoration(
// //                 color: Colors.green.shade50,
// //                 borderRadius: BorderRadius.circular(15),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: Colors.grey.withOpacity(0.2),
// //                     blurRadius: 6,
// //                     offset: const Offset(0, 3),
// //                   ),
// //                 ],
// //               ),
// //               child: TextField(
// //                 decoration: InputDecoration(
// //                   prefixIcon: const Icon(Icons.search, color: Colors.green),
// //                   hintText: "Search Contractors, Workers, or Projects...",
// //                   hintStyle: TextStyle(
// //                     color: Colors.grey.shade600,
// //                     fontSize: 15,
// //                   ),
// //                   border: InputBorder.none,
// //                   contentPadding:
// //                       const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
// //                 ),
// //               ),
// //             ),

// //             const SizedBox(height: 15),

// //             // 🌿 Tab Bar
// //             Container(
// //               decoration: BoxDecoration(
// //                 color: Colors.green.shade100.withOpacity(0.4),
// //                 borderRadius: BorderRadius.circular(25),
// //               ),
// //               child: TabBar(
// //                 controller: _tabController,
// //                 labelColor: Colors.white,
// //                 unselectedLabelColor: Colors.green.shade700,
// //                 indicator: BoxDecoration(
// //                   borderRadius: BorderRadius.circular(25),
// //                   gradient: const LinearGradient(
// //                     colors: [
// //                       Color.fromARGB(255, 122, 192, 122),
// //                       Color.fromARGB(255, 59, 126, 59),
// //                     ],
// //                   ),
// //                 ),
// //                 labelStyle: const TextStyle(
// //                   fontWeight: FontWeight.w600,
// //                   fontSize: 14,
// //                 ),
// //                 tabs: const [
// //                   Tab(text: "Contractors"),
// //                   Tab(text: "Workers"),
// //                   Tab(text: "MyRequests"),
// //                   Tab(text: "Designs"),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(height: 20),

// //             // 🧩 TabBar View Content
// //             Expanded(
// //               child: TabBarView(
// //                 controller: _tabController,
// //                 children: [
// //                   _buildList(contractors),
// //                   _buildList(workers),
// //                   _buildPlaceholder("My Requests"),
// //                   _buildPlaceholder("Designs"),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // 🧱 Function to Build Contractor / Worker List
// //   Widget _buildList(List<Map<String, dynamic>> data) {
// //     return ListView.builder(
// //       padding: const EdgeInsets.only(top: 5),
// //       itemCount: data.length,
// //       itemBuilder: (context, index) {
// //         final person = data[index];
// //         return Card(
// //           elevation: 4,
// //           margin: const EdgeInsets.symmetric(vertical: 10),
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(20),
// //           ),
// //           child: Padding(
// //             padding: const EdgeInsets.all(12),
// //             child: Row(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 // Profile Pic
// //                 CircleAvatar(
// //                   radius: 35,
// //                   backgroundImage: NetworkImage(person['image']),
// //                 ),
// //                 const SizedBox(width: 15),

// //                 // Info
// //                 Expanded(
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         person['name'],
// //                         style: const TextStyle(
// //                             fontSize: 16, fontWeight: FontWeight.bold),
// //                       ),
// //                       const SizedBox(height: 5),
// //                       Text(
// //                         person['type'],
// //                         style: TextStyle(
// //                             color: Colors.green.shade700, fontSize: 14),
// //                       ),
// //                       const SizedBox(height: 5),
// //                       Row(
// //                         children: [
// //                           const Icon(Icons.location_on,
// //                               color: Colors.grey, size: 18),
// //                           const SizedBox(width: 3),
// //                           Expanded(
// //                             child: Text(
// //                               person['address'],
// //                               style: const TextStyle(
// //                                   color: Colors.black54, fontSize: 13),
// //                               overflow: TextOverflow.ellipsis,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                       const SizedBox(height: 5),
// //                       Row(
// //                         children: [
// //                           const Icon(Icons.star,
// //                               color: Colors.amber, size: 18),
// //                           Text("${person['rating']} / 5",
// //                               style: const TextStyle(
// //                                   color: Colors.black54, fontSize: 13)),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                 ),

// //                 // Buttons
// //                 Column(
// //                   children: [
// //                     ElevatedButton(
// //                       onPressed: () {},
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor:
// //                             const Color.fromARGB(255, 70, 124, 70),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(10),
// //                         ),
// //                         padding: const EdgeInsets.symmetric(
// //                             horizontal: 12, vertical: 8),
// //                       ),
// //                       child: const Text("Connect",
// //                           style: TextStyle(fontSize: 12, color: Colors.white)),
// //                     ),
// //                     const SizedBox(height: 6),
// //                     OutlinedButton(
// //                       onPressed: () {},
// //                       style: OutlinedButton.styleFrom(
// //                         side: const BorderSide(
// //                             color: Color.fromARGB(255, 70, 124, 70)),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(10),
// //                         ),
// //                         padding: const EdgeInsets.symmetric(
// //                             horizontal: 12, vertical: 8),
// //                       ),
// //                       child: const Text("Message",
// //                           style: TextStyle(
// //                               fontSize: 12,
// //                               color: Color.fromARGB(255, 70, 124, 70))),
// //                     ),
// //                   ],
// //                 ),
// //               ],
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   // 🌿 Placeholder for other tabs
// //   Widget _buildPlaceholder(String title) {
// //     return Center(
// //       child: Text(
// //         "Explore $title here 🌿",
// //         style: TextStyle(
// //           fontSize: 16,
// //           color: Colors.grey.shade700,
// //           fontWeight: FontWeight.w500,
// //         ),
// //       ),
// //     );
// //   }
// // }


// // ignore_for_file: file_names
// import 'package:flutter/material.dart';

// class Explorepage extends StatefulWidget {
//   const Explorepage({super.key});

//   @override
//   State<Explorepage> createState() => _ExplorepageState();
// }

// class _ExplorepageState extends State<Explorepage>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   final List<Map<String, dynamic>> contractors = [
//     {
//       'name': 'Ramesh Patil',
//       'type': 'Civil Contractor',
//       'address': 'Pune, Maharashtra',
//       'rating': 4.8,
//       'image': 'https://cdn-icons-png.flaticon.com/512/2922/2922510.png'
//     },
//     {
//       'name': 'Amit Singh',
//       'type': 'Electrical Contractor',
//       'address': 'Nashik, Maharashtra',
//       'rating': 4.5,
//       'image': 'https://cdn-icons-png.flaticon.com/512/219/219969.png'
//     },
//   ];

//   final List<Map<String, dynamic>> workers = [
//     {
//       'name': 'Vikas Jadhav',
//       'type': 'Plumber',
//       'address': 'Kolhapur, Maharashtra',
//       'rating': 4.6,
//       'image': 'https://cdn-icons-png.flaticon.com/512/2922/2922506.png'
//     },
//     {
//       'name': 'Suresh Pawar',
//       'type': 'Painter',
//       'address': 'Mumbai, Maharashtra',
//       'rating': 4.7,
//       'image': 'https://cdn-icons-png.flaticon.com/512/219/219983.png'
//     },
//   ];

//   @override
//   void initState() {
//     _tabController = TabController(length: 4, vsync: this);
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // 🔍 Search Bar
//             Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: TextField(
//                 decoration: InputDecoration(
//                   hintText: 'Search for contractors, workers, or designs...',
//                   prefixIcon: Icon(Icons.search, color: Colors.green.shade800),
//                   filled: true,
//                   fillColor: Colors.green.shade50,
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(20),
//                     borderSide: BorderSide.none,
//                   ),
//                 ),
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
//                   // CONTRACTORS TAB
//                   ListView.builder(
//                     padding: const EdgeInsets.all(12),
//                     itemCount: contractors.length,
//                     itemBuilder: (context, index) {
//                       final item = contractors[index];
//                       return _buildProfileCard(item);
//                     },
//                   ),

//                   // WORKERS TAB
//                   ListView.builder(
//                     padding: const EdgeInsets.all(12),
//                     itemCount: workers.length,
//                     itemBuilder: (context, index) {
//                       final item = workers[index];
//                       return _buildProfileCard(item);
//                     },
//                   ),

//                   // MY REQUESTS TAB
//                   ListView(
//                     padding: const EdgeInsets.all(12),
//                     children: [
//                       _buildRequestTile(
//                           "Request to Amit Singh (Electrical Contractor)",
//                           "Pending"),
//                       _buildRequestTile(
//                           "Request to Vikas Jadhav (Plumber)", "Accepted"),
//                       _buildRequestTile(
//                           "Request to Ramesh Patil (Civil Contractor)",
//                           "Declined"),
//                     ],
//                   ),

//                   // DESIGNS TAB
//                   _buildDesignChatbot(context),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // 🔹 Profile Card (Contractor / Worker)
//   Widget _buildProfileCard(Map<String, dynamic> item) {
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
//                   Text(item['name'],
//                       style:
//                           const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                   Text(item['type'],
//                       style: const TextStyle(color: Colors.black54, fontSize: 14)),
//                   Text(item['address'],
//                       style: const TextStyle(color: Colors.black54, fontSize: 13)),
//                   const SizedBox(height: 5),
//                   Row(
//                     children: [
//                       Icon(Icons.star, color: Colors.amber, size: 18),
//                       Text(item['rating'].toString(),
//                           style: const TextStyle(color: Colors.black54)),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       ElevatedButton(
//                         onPressed: () {},
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.green.shade700,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         child: const Text("Connect"),
//                       ),
//                       const SizedBox(width: 8),
//                       OutlinedButton(
//                         onPressed: () {},
//                         style: OutlinedButton.styleFrom(
//                           side: BorderSide(color: Colors.green.shade700),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         child: const Text("Message"),
//                       ),
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // 🔹 My Requests Tile
//   Widget _buildRequestTile(String title, String status) {
//     Color color;
//     if (status == "Pending") color = Colors.orange;
//     else if (status == "Accepted") color = Colors.green;
//     else color = Colors.red;

//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: const Icon(Icons.request_page, color: Colors.green),
//         title: Text(title),
//         trailing: Text(
//           status,
//           style: TextStyle(color: color, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }

//   // 🔹 Design Chatbot Section
//   Widget _buildDesignChatbot(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.chat_bubble_outline,
//                 size: 60, color: Colors.green),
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
// }


// ignore_for_file: file_names
import 'package:flutter/material.dart';

class Explorepage extends StatefulWidget {
  const Explorepage({super.key});

  @override
  State<Explorepage> createState() => _ExplorepageState();
}

class _ExplorepageState extends State<Explorepage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
    _tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                  Text(item['name'],
                      style:
                          const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(item['type'],
                      style: const TextStyle(color: Colors.black54, fontSize: 14)),
                  Text(item['address'],
                      style: const TextStyle(color: Colors.black54, fontSize: 13)),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 18),
                      Text(item['rating'].toString(),
                          style: const TextStyle(color: Colors.black54)),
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
                                backgroundColor:
                                    connected ? Colors.white : Colors.green.shade700,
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
                                  color:
                                      connected ? Colors.green.shade700 : Colors.white,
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
                  Text(item['name'],
                      style:
                          const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(item['type'],
                      style: const TextStyle(color: Colors.black54, fontSize: 14)),
                  Text(item['address'],
                      style: const TextStyle(color: Colors.black54, fontSize: 13)),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 18),
                      Text(item['rating'].toString(),
                          style: const TextStyle(color: Colors.black54)),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                item['status'],
                style: const TextStyle(color: Colors.white),
              ),
            )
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
            const Icon(Icons.chat_bubble_outline,
                size: 60, color: Colors.green),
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
