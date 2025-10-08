
// import 'package:flutter/material.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: AccountTypePage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// class AccountType {
//   final String label;
//   final String subtitle;
//   final String asset;
//   final Offset slideBegin;

//   AccountType(this.label, this.subtitle, this.asset, this.slideBegin);
// }

// class AccountTypePage extends StatefulWidget {
//   const AccountTypePage({Key? key}) : super(key: key);

//   @override
//   State<AccountTypePage> createState() => _AccountTypePageState();
// }

// class _AccountTypePageState extends State<AccountTypePage>
//     with TickerProviderStateMixin {
//   late AnimationController _controller;
//   late List<Animation<Offset>> _cardAnimations;

//   final List<AccountType> accountTypes = [
//     AccountType('User Account', 'For individuals seeking services.', 'assets/user.jpeg', const Offset(-1, 0)),
//     AccountType('Contractor Account', 'For businesses and freelancers offering services.', 'assets/contractor.jpeg', const Offset(1, 0)),
//     AccountType('Worker Account', 'For individuals looking to work.', 'assets/worker.jpeg', const Offset(0, 1)),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(milliseconds: 1400),
//       vsync: this,
//     );

//     _cardAnimations = [
//       Tween<Offset>(begin: accountTypes[0].slideBegin, end: Offset.zero).animate(
//         CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.easeOut))),
//       Tween<Offset>(begin: accountTypes[1].slideBegin, end: Offset.zero).animate(
//         CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.7, curve: Curves.easeOut))),
//       Tween<Offset>(begin: accountTypes[2].slideBegin, end: Offset.zero).animate(
//         CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.9, curve: Curves.easeOut))),
//     ];

//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   Widget _buildAccountOption(AccountType type, Animation<Offset> animation) {
//     return SlideTransition(
//       position: animation,
//       child: Card(
//         margin: const EdgeInsets.symmetric(vertical: 12),
//         elevation: 2,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//         child: ListTile(
//           leading: Image.asset(type.asset, width: 42, height: 42),
//           title: Text(type.label, style: const TextStyle(fontWeight: FontWeight.bold)),
//           subtitle: Text(type.subtitle),
//           onTap: () {}, // Handle selection if needed
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Color(0xFFF5F7ED), // Top: Light beige/ivory
//               Color(0xFFEAF5ED), // Mid: light greenish base
//               Color(0xFFB4E1BE), // Bottom: subtle pale green
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 22),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 60),
//                 const Text(
//                   'Select your account type to get started',
//                   style: TextStyle(fontSize: 20, color: Colors.black87, fontWeight: FontWeight.w600),
//                 ),
//                 const SizedBox(height: 34),
//                 ...List.generate(
//                   accountTypes.length,
//                   (i) => _buildAccountOption(accountTypes[i], _cardAnimations[i]),
//                 ),
//                 const Spacer(),
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF388E42),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                     ),
//                     onPressed: () {},
//                     child: const Text('Continue', style: TextStyle(fontSize: 18)),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Center(
//                   child: TextButton(
//                     onPressed: () {},
//                     child: const Text('Skip for now'),
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const AccountTypePage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
    );
  }
}

class AccountType {
  final String label;
  final String subtitle;
  final String asset;
  final Offset slideBegin;

  AccountType(this.label, this.subtitle, this.asset, this.slideBegin);
}

class AccountTypePage extends StatefulWidget {
  const AccountTypePage({Key? key}) : super(key: key);

  @override
  State<AccountTypePage> createState() => _AccountTypePageState();
}

class _AccountTypePageState extends State<AccountTypePage>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<Offset>> _cardAnimations;
  late List<Animation<double>> _iconScaleAnimations;

  final List<AccountType> accountTypes = [
    AccountType('User Account', 'For individuals seeking services.', 'assets/user.jpeg', const Offset(-1, 0)),
    AccountType('Contractor Account', 'For businesses and freelancers offering services.', 'assets/contractor.jpeg', const Offset(1, 0)),
    AccountType('Worker Account', 'For individuals looking to work.', 'assets/worker.jpeg', const Offset(0, 1)),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    // Staggered card slide animations
    _cardAnimations = [
      Tween<Offset>(begin: accountTypes[0].slideBegin, end: Offset.zero).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.easeOut))),
      Tween<Offset>(begin: accountTypes[1].slideBegin, end: Offset.zero).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.7, curve: Curves.easeOut))),
      Tween<Offset>(begin: accountTypes[2].slideBegin, end: Offset.zero).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.9, curve: Curves.easeOut))),
    ];

    // Staggered icon pop-in (scale) animations
    _iconScaleAnimations = [
      Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.3, 0.6, curve: Curves.elasticOut))),
      Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.5, 0.8, curve: Curves.elasticOut))),
      Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.7, 1.0, curve: Curves.elasticOut))),
    ];

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAccountOption(AccountType type, Animation<Offset> cardAnim, Animation<double> iconAnim) {
    return SlideTransition(
      position: cardAnim,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 12),
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ListTile(
          leading: ScaleTransition(
            scale: iconAnim,
            child: CircleAvatar(
              backgroundColor: Colors.green.shade50,
              child: Image.asset(type.asset, width: 36, height: 36),
            ),
          ),
          title: Text(type.label,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Text(type.subtitle, style: const TextStyle(color: Colors.black54)),
          onTap: () {}, // Handle card selection if needed
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF5F7ED),
              Color(0xFFEAF5ED),
              Color(0xFFB4E1BE),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),
                Text(
                  'Select your account type to get started',
                  style: GoogleFonts.poppins(
                      fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black87),
                ),
                const SizedBox(height: 34),
                ...List.generate(
                  accountTypes.length,
                  (i) => _buildAccountOption(accountTypes[i], _cardAnimations[i], _iconScaleAnimations[i]),
                ),
                const Spacer(),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () {},
                    child: const Text('Continue', style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Skip for now'),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}




