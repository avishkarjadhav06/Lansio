// import 'package:flutter/material.dart';

// // --- 1. Data Model for a Client Request ---
// class ClientRequest {
//   final String clientName;
//   final String projectType;
//   final String location;
//   final String expectedDuration;
//   final String requirement;
//   bool isAccepted; // To track if the request is accepted
//   bool isRejected; // To track if the request is rejected

//   ClientRequest({
//     required this.clientName,
//     required this.projectType,
//     required this.location,
//     required this.expectedDuration,
//     required this.requirement,
//     this.isAccepted = false,
//     this.isRejected = false,
//   });

//   // Helper to determine if action buttons should be shown
//   bool get hasActioned => isAccepted || isRejected;
// }

// // --- 2. Main Screen Widget ---
// class ClientRequestScreen extends StatefulWidget {
//   const ClientRequestScreen({super.key});

//   @override
//   State<ClientRequestScreen> createState() => _ClientRequestScreenState();
// }

// class _ClientRequestScreenState extends State<ClientRequestScreen> {
//   // Sample data for client requests
//   final List<ClientRequest> _requests = [
//     ClientRequest(
//       clientName: 'Client Name One',
//       projectType: 'Garden Modernizing',
//       location: 'Pune, Maharashtra',
//       expectedDuration: '2-3 weeks',
//       requirement: 'Small garden, require flowering plants',
//     ),
//     ClientRequest(
//       clientName: 'Client Name Two',
//       projectType: 'New Landscape Design',
//       location: 'Mumbai, Maharashtra',
//       expectedDuration: '4 weeks',
//       requirement: 'Large area (500 sq ft), focus on low-maintenance plants.',
//     ),
//     ClientRequest(
//       clientName: 'Client Name Three',
//       projectType: 'Tree Planting',
//       location: 'Bangalore, Karnataka',
//       expectedDuration: '1 week',
//       requirement: 'Plant 10 fruit trees, specific types: mango, guava, lemon.',
//     ),
//   ];

//   void _handleAccept(int index) {
//     setState(() {
//       _requests[index].isAccepted = true;
//       _requests[index].isRejected = false; // Ensure it's not rejected if accepted
//       // In a real app, you'd also send this status to a backend
//       _showSnackBar('Request from ${_requests[index].clientName} accepted!');
//     });
//   }

//   void _handleReject(int index) {
//     setState(() {
//       _requests[index].isRejected = true;
//       _requests[index].isAccepted = false; // Ensure it's not accepted if rejected
//       // In a real app, you'd also send this status to a backend
//       _showSnackBar('Request from ${_requests[index].clientName} rejected!');
//     });
//   }

//   void _showSnackBar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // appBar: AppBar(
//       //   title: const Text('Client Requests', style: TextStyle(color: Colors.white)),
//       //   backgroundColor: Color(0xFF4C8A4C), // Assuming a green theme
//       //   iconTheme: IconThemeData(color: Colors.white),
//       // ),
//       backgroundColor: Color(0xFFF5F5E9), // Light background color
//       body: _requests.isEmpty
//           ? const Center(
//               child: Text(
//                 'No new client requests.',
//                 style: TextStyle(fontSize: 16, color: Colors.grey),
//               ),
//             )
//           : ListView.builder(
//               padding: const EdgeInsets.all(16.0),
//               itemCount: _requests.length,
//               itemBuilder: (context, index) {
//                 final request = _requests[index];
//                 return _buildRequestCard(context, request, index);
//               },
//             ),
//     );
//   }

//   Widget _buildRequestCard(
//       BuildContext context, ClientRequest request, int index) {
//     final Color primaryGreen = Color(0xFF4C8A4C); // Theme color
//     final Color lightGreyBackground = Color(0xFFF0F0F0); // For checkbox circle

//     return Card(
//       margin: const EdgeInsets.only(bottom: 16.0),
//       color: Colors.white,
//       elevation: 3.0,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12.0),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Circular icon/placeholder as shown in sketch
//                 Container(
//                   width: 36,
//                   height: 36,
//                   decoration: BoxDecoration(
//                     color: lightGreyBackground,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: Colors.grey.shade400, width: 1.0),
//                   ),
//                   child: Icon(Icons.person_outline, color: Colors.grey.shade600, size: 20),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         request.clientName,
//                         style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black87),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         '- Project Type: ${request.projectType}',
//                         style: TextStyle(fontSize: 14, color: Colors.black54),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         '- Location: ${request.location}',
//                         style: TextStyle(fontSize: 14, color: Colors.black54),
//                       ),
//                     ],
//                   ),
//                 ),
//                 // Accept/Reject buttons are handled below, here's for initial layout
//                 // (Empty space or other leading element if needed)
//               ],
//             ),
//             const Divider(height: 24, thickness: 0.5),
//             Text(
//               'Expected Duration: ${request.expectedDuration}',
//               style: TextStyle(fontSize: 14, color: Colors.black87),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'Requirement:',
//               style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87),
//             ),
//             const SizedBox(height: 4),
//             // Requirement details in a TextField-like container
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(8.0),
//               decoration: BoxDecoration(
//                 color: lightGreyBackground,
//                 borderRadius: BorderRadius.circular(8.0),
//                 border: Border.all(color: Colors.grey.shade300),
//               ),
//               child: Text(
//                 request.requirement,
//                 style: TextStyle(fontSize: 14, color: Colors.black54),
//               ),
//             ),
//             const SizedBox(height: 16),
//             // --- Accept/Reject Buttons ---
//             // Only show buttons if the request hasn't been actioned yet
//             if (!request.hasActioned)
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   // Accept Button (Check Mark)
//                   ElevatedButton(
//                     onPressed: () => _handleAccept(index),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: primaryGreen,
//                       foregroundColor: Colors.white,
//                       shape: const CircleBorder(),
//                       padding: const EdgeInsets.all(10),
//                       elevation: 3,

//                     ),
//                     child: const Icon(Icons.check),
//                   ),
//                   const SizedBox(width: 12),
//                   // Reject Button (Cross Mark)
//                   ElevatedButton(
//                     onPressed: () => _handleReject(index),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.red.shade700, // A clear reject color
//                       foregroundColor: Colors.white,
//                       shape: const CircleBorder(),
//                       padding: const EdgeInsets.all(10),
//                       elevation: 3,
//                     ),
//                     child: const Icon(Icons.close),
//                   ),
//                 ],
//               )
//             else // Show status if actioned
//               Center(
//                 child: Text(
//                   request.isAccepted ? 'Request Accepted' : 'Request Rejected',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: request.isAccepted ? primaryGreen : Colors.red.shade700,

//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // --- 3. Run the App (if you want to test this as a standalone app) ---
import 'package:flutter/material.dart';
import 'package:lansio/View/Contractor/Tender.dart';

// --- 1. Data Model for a Client Request ---
class ClientRequest {
  final String clientName;
  final String projectType;
  final String location;
  final String expectedDuration;
  final String requirement;
  bool isAccepted; // To track if the request is accepted
  bool isRejected; // To track if the request is rejected

  ClientRequest({
    required this.clientName,
    required this.projectType,
    required this.location,
    required this.expectedDuration,
    required this.requirement,
    this.isAccepted = false,
    this.isRejected = false,
  });

  // Helper to determine if action buttons should be shown
  bool get hasActioned => isAccepted || isRejected;
}

// --- 2. Main Screen Widget ---
class ClientRequestScreen extends StatefulWidget {
  const ClientRequestScreen({super.key});

  @override
  State<ClientRequestScreen> createState() => _ClientRequestScreenState();
}

class _ClientRequestScreenState extends State<ClientRequestScreen> {
  // Sample data for client requests
  final List<ClientRequest> requests = [
    ClientRequest(
      clientName: 'Client Name One',
      projectType: 'Garden Modernizing',
      location: 'Pune, Maharashtra',
      expectedDuration: '2-3 weeks',
      requirement: 'Small garden, require flowering plants',
    ),
    ClientRequest(
      clientName: 'Client Name Two',
      projectType: 'New Landscape Design',
      location: 'Mumbai, Maharashtra',
      expectedDuration: '4 weeks',
      requirement: 'Large area (500 sq ft), focus on low-maintenance plants.',
    ),
    ClientRequest(
      clientName: 'Client Name Three',
      projectType: 'Tree Planting',
      location: 'Bangalore, Karnataka',
      expectedDuration: '1 week',
      requirement: 'Plant 10 fruit trees, specific types: mango, guava, lemon.',
    ),
  ];

  void _handleAccept(int index) {
    setState(() {
      requests[index].isAccepted = true;
      requests[index].isRejected =
          false; // Ensure it's not rejected if accepted
      // In a real app, you'd also send this status to a backend
      _showSnackBar('Request from ${requests[index].clientName} accepted!');
    });
  }

  void _handleReject(int index) {
    setState(() {
      requests[index].isRejected = true;
      requests[index].isAccepted =
          false; // Ensure it's not accepted if rejected
      // In a real app, you'd also send this status to a backend
      _showSnackBar('Request from ${requests[index].clientName} rejected!');
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  // Define a dummy action for the new button

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('Client Requests', style: TextStyle(color: Colors.white)),
      //   backgroundColor: Color(0xFF4C8A4C), // Assuming a green theme
      //   iconTheme: IconThemeData(color: Colors.white),
      // ),
      backgroundColor: Color(0xFFF5F5E9), // Light background color
      body: requests.isEmpty
          ? const Center(
              child: Text(
                'No new client requests.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: requests.length,
              itemBuilder: (context, index) {
                final request = requests[index];
                return _buildRequestCard(context, request, index);
              },
            ),
    );
  }

  Widget _buildRequestCard(
    BuildContext context,
    ClientRequest request,
    int index,
  ) {
    final Color primaryGreen = Color(0xFF4C8A4C); // Theme color
    final Color lightGreyBackground = Color(0xFFF0F0F0); // For checkbox circle

    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      color: Colors.white,
      elevation: 3.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Circular icon/placeholder as shown in sketch
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: lightGreyBackground,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade400, width: 1.0),
                  ),
                  child: Icon(
                    Icons.person_outline,
                    color: Colors.grey.shade600,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.clientName,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '- Project Type: ${request.projectType}',
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '- Location: ${request.location}',
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
                // Accept/Reject buttons are handled below, here's for initial layout
                // (Empty space or other leading element if needed)
              ],
            ),
            const Divider(height: 24, thickness: 0.5),
            Text(
              'Expected Duration: ${request.expectedDuration}',
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const SizedBox(height: 8),
            Text(
              'Requirement:',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            // Requirement details in a TextField-like container
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: lightGreyBackground,
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                request.requirement,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ),
            const SizedBox(height: 16),
            // --- Accept/Reject Buttons ---
            // Only show buttons if the request hasn't been actioned yet
            if (!request.hasActioned)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Accept Button (Check Mark)
                  ElevatedButton(
                    onPressed: () => _handleAccept(index),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                      foregroundColor: Colors.white,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(10),
                      elevation: 3,
                    ),
                    child: const Icon(Icons.check),
                  ),
                  const SizedBox(width: 12),
                  // Reject Button (Cross Mark)
                  ElevatedButton(
                    onPressed: () => _handleReject(index),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.red.shade700, // A clear reject color
                      foregroundColor: Colors.white,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(10),
                      elevation: 3,
                    ),
                    child: const Icon(Icons.close),
                  ),
                ],
              )
            else // Show status and (potentially) a button if actioned
              Row(
                mainAxisAlignment: request.isAccepted
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.center,
                children: [
                  Text(
                    request.isAccepted
                        ? 'Request Accepted'
                        : 'Request Rejected',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: request.isAccepted
                          ? primaryGreen
                          : Colors.red.shade700,
                    ),
                  ),
                  // Add the button ONLY if the request is accepted
                  if (request.isAccepted) ...[
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) {
                              return Tender(
                                clientName: requests[index].clientName,
                                projectName: requests[index].clientName,
                              );
                            },
                          ),
                        );
                      },
                      icon: const Icon(Icons.send, size: 18),
                      label: const Text('Share Tender'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }
}

// --- 3. Run the App (if you want to test this as a standalone app) ---
