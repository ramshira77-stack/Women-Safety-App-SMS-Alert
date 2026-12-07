// import 'package:flutter/material.dart';
// import 'package:womensafety/user/sendreport.dart';
// import 'package:womensafety/user/view_reply.dart';
// import 'package:womensafety/user/viewguardian.dart';
// import 'package:womensafety/user/viewmotivationvideo.dart';
// import 'package:womensafety/user/viewpolicestation.dart';
// import 'package:womensafety/user/viewprofile.dart';
// import 'package:womensafety/user/viewrule.dart';
// import 'package:womensafety/user/viewsendreport.dart';
// import 'package:womensafety/user/viewwomensafety.dart';
// import 'package:womensafety/user/viewzone.dart';
//
// import '../login.dart';
// import '../womensafetyofficer/viewmotivation.dart';
// import '../womensafetyofficer/viewrule.dart';
// import 'addguardian.dart';
// import 'changepassword.dart';
//
//
// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: user_newhome(),
//   ));
// }
//
// class user_newhome extends StatefulWidget {
//   const user_newhome({super.key});
//
//   @override
//   State<user_newhome> createState() => _user_newhomeState();
// }
//
// class _user_newhomeState extends State<user_newhome> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // drawer: const Drawer(
//       //   child: DrawerContent(),
//       // ),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.black87),
//         // actions: const [
//         //   Icon(Icons.notifications_none),
//         //   SizedBox(width: 16),
//         // ],
//       ),
//       backgroundColor: const Color(0xFFF5F6FA),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Row(
//               children: [
//                 CircleAvatar(
//                   backgroundImage: AssetImage('assets/user.jpg'),
//                   radius: 25,
//                 ),
//                 SizedBox(width: 12),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Hi user,',
//                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                     ),
//                     Text(
//                       'What do you want to do today?',
//                       style: TextStyle(color: Colors.black54),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const SizedBox(height: 30),
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: const [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(''),
//                       SizedBox(height: 6),
//                       Text(
//                         '',
//                         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(''),
//                       SizedBox(height: 6),
//                       Text(
//                         '',
//                         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 25),
//             const Text(
//               'Quick Actions',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 15),
//             Expanded(
//               child: GridView.count(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 15,
//                 mainAxisSpacing: 15,
//                 children: [
//                   ActionCard(
//                     title: 'view profile',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => ViewProfilePage(title: '')),
//                       );
//                     },
//                   ),
//                   ActionCard(
//                     title: 'add guardian',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => addguardian(title: '')),
//                       );
//                     },
//                   ),
//                   ActionCard(
//                     title: 'view guardian',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => viewguardian(title: '')),
//                       );
//                     },
//                   ),
//
//                   ActionCard(
//                     title: 'view zone',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => user_viewzone(title: '')),
//                       );
//                     },
//                   ),
//                   ActionCard(
//                     title: 'view motivation',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => userviewmotivation(title: '')),
//                       );
//                     },
//                   ),
//                   ActionCard(
//                     title: 'view rule',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => userviewrule(title: '')),
//                       );
//                     },
//                   ),
//
//                   ActionCard(
//                     title: 'Nearby Police Station',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => user_policestation(title: '')),
//                       );
//                     },
//                   ),  ActionCard(
//                     title: 'view report',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => userviewsendreport(title: '')),
//                       );
//                     },
//                   ),
//
//                   ActionCard(
//                     title: 'view womensaftyofficer',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => user_womensafety (title: '')),
//                       );
//                     },
//                   ),
//                   ActionCard(
//                     title: 'Complaints',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => userview_reply (title: '')),
//                       );
//                     },
//                   ),
//
//
//                   ActionCard(
//                     title: 'change password',
//                     color: Colors.deepPurple,
//                     icon: Icons.table_view_outlined,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => userchangepassword(title: '')),
//                       );
//                     },
//                   ),
//
//                   ActionCard(
//                     title: 'logout',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => login(title: '')),
//                       );
//                     },
//                   ),
//
//                 ],
//               ),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class ActionCard extends StatelessWidget {
//   final String title;
//   final Color color;
//   final IconData icon;
//   final VoidCallback? onTap; // ADD this
//
//   const ActionCard({
//     super.key,
//     required this.title,
//     required this.color,
//     required this.icon,
//     this.onTap, // ADD this
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap, // USE this
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CircleAvatar(
//               backgroundColor: color,
//               child: Icon(icon, color: Colors.white),
//             ),
//             const SizedBox(height: 10),
//             Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
// // class DrawerContent extends StatefulWidget {
// //   const DrawerContent({super.key});
// //
// //   @override
// //   State<DrawerContent> createState() => _DrawerContentState();
// // }
//
// // class _DrawerContentState extends State<DrawerContent> {
// //   void showDrawerMessage(String message) {
// //     Navigator.pop(context); // Close drawer
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(content: Text(message)),
// //     );
// //   }
// //
// //   // @override
// //   // Widget build(BuildContext context) {
// //   //   return ListView(
// //   //     padding: EdgeInsets.zero,
// //   //     children: [
// //   //       const DrawerHeader(
// //   //         decoration: BoxDecoration(color: Colors.blue),
// //   //         child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
// //   //       ),
// //   //       ListTile(
// //   //         leading: const Icon(Icons.dashboard),
// //   //         title: const Text('Dashboard'),
// //   //         onTap: () => showDrawerMessage('Dashboard selected'),
// //   //       ),
// //   //       ListTile(
// //   //         leading: const Icon(Icons.receipt),
// //   //         title: const Text('Add User'),
// //   //         onTap: () => showDrawerMessage('Bills selected'),
// //   //       ),
// //   //       ListTile(
// //   //         leading: const Icon(Icons.send),
// //   //         title: const Text('Transfers'),
// //   //         onTap: () => showDrawerMessage('Transfers selected'),
// //   //       ),
// //   //       ListTile(
// //   //         leading: const Icon(Icons.settings),
// //   //         title: const Text('Settings'),
// //   //         onTap: () => showDrawerMessage('Settings selected'),
// //   //       ),
// //   //     ],
// //   //   );
// //   // }
// // }

// import 'dart:math' as math;
// import 'package:flutter/material.dart';
// import 'package:womensafety/user/sendreport.dart';
// import 'package:womensafety/user/view_reply.dart';
// import 'package:womensafety/user/viewguardian.dart';
// import 'package:womensafety/user/viewmotivationvideo.dart';
// import 'package:womensafety/user/viewpolicestation.dart';
// import 'package:womensafety/user/viewprofile.dart';
// import 'package:womensafety/user/viewrule.dart';
// import 'package:womensafety/user/viewsendreport.dart';
// import 'package:womensafety/user/viewwomensafety.dart';
// import 'package:womensafety/user/viewzone.dart';
// import '../login.dart';
// import 'addguardian.dart';
// import 'changepassword.dart';
//
// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: user_newhome(),
//   ));
// }
//
// // ─── Floating Petal ───────────────────────────────────────────────────────────
// class _Petal {
//   double x, y, vy, radius, opacity, wobble, wobbleSpeed;
//   Color color;
//   _Petal({
//     required this.x, required this.y, required this.vy,
//     required this.radius, required this.opacity,
//     required this.wobble, required this.wobbleSpeed, required this.color,
//   });
// }
//
// class PetalPainter extends CustomPainter {
//   final List<_Petal> petals;
//   final double tick;
//   PetalPainter({required this.petals, required this.tick});
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     for (final p in petals) {
//       final dx = math.sin(tick * p.wobbleSpeed + p.wobble) * 18;
//       canvas.drawCircle(
//         Offset(p.x + dx, p.y), p.radius,
//         Paint()..color = p.color.withOpacity(p.opacity),
//       );
//     }
//   }
//
//   @override
//   bool shouldRepaint(_) => true;
// }
//
// // ─── Wave Painter ─────────────────────────────────────────────────────────────
// class WavePainter extends CustomPainter {
//   final double phase;
//   WavePainter(this.phase);
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     void drawWave(double heightFactor, Color color) {
//       final path = Path();
//       path.moveTo(0, size.height);
//       for (double x = 0; x <= size.width; x += 4) {
//         final y = size.height * heightFactor +
//             math.sin((x / size.width * 2 * math.pi) + phase) * 26 +
//             math.sin((x / size.width * 3.5 * math.pi) + phase * 1.2) * 12;
//         path.lineTo(x, y);
//       }
//       path.lineTo(size.width, size.height);
//       path.close();
//       canvas.drawPath(path, Paint()..color = color);
//     }
//
//     drawWave(0.70, const Color(0xFFF3E8FF).withOpacity(0.65));
//     drawWave(0.78, const Color(0xFFFCE7F3).withOpacity(0.50));
//     drawWave(0.86, const Color(0xFFEDE9FE).withOpacity(0.38));
//   }
//
//   @override
//   bool shouldRepaint(_) => true;
// }
//
// // ─── Dot Grid ─────────────────────────────────────────────────────────────────
// class _DotGridPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()..color = const Color(0xFFD946EF).withOpacity(0.055);
//     for (double x = 0; x < size.width; x += 28) {
//       for (double y = 0; y < size.height; y += 28) {
//         canvas.drawCircle(Offset(x, y), 1.4, p);
//       }
//     }
//   }
//   @override
//   bool shouldRepaint(_) => false;
// }
//
// class user_newhome extends StatefulWidget {
//   const user_newhome({super.key});
//
//   @override
//   State<user_newhome> createState() => _user_newhomeState();
// }
//
// class _user_newhomeState extends State<user_newhome> with TickerProviderStateMixin {
//   late AnimationController _waveCtrl, _petalCtrl, _entranceCtrl;
//   late Animation<double> _entranceFade, _entranceScale;
//   late Animation<Offset> _entranceSlide;
//
//   final List<_Petal> _petals = [];
//   final math.Random _rng = math.Random();
//
//   @override
//   void initState() {
//     super.initState();
//     _waveCtrl = AnimationController(vsync: this,
//         duration: const Duration(seconds: 5))..repeat();
//     _petalCtrl = AnimationController(vsync: this,
//         duration: const Duration(seconds: 8))..repeat();
//     _entranceCtrl = AnimationController(vsync: this,
//         duration: const Duration(milliseconds: 1000));
//
//     _entranceFade = Tween<double>(begin: 0, end: 1).animate(
//         CurvedAnimation(parent: _entranceCtrl,
//             curve: const Interval(0, 0.65, curve: Curves.easeOut)));
//     _entranceSlide = Tween<Offset>(
//         begin: const Offset(0, 0.35), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _entranceCtrl,
//         curve: const Interval(0.1, 0.9, curve: Curves.easeOutCubic)));
//     _entranceScale = Tween<double>(begin: 0.85, end: 1.0).animate(
//         CurvedAnimation(parent: _entranceCtrl,
//             curve: const Interval(0.1, 0.85, curve: Curves.easeOutBack)));
//
//     _spawnPetals();
//     _petalCtrl.addListener(_floatPetals);
//     _entranceCtrl.forward();
//   }
//
//   void _spawnPetals() {
//     final colors = [const Color(0xFFF0ABFC), const Color(0xFFFDA4AF),
//       const Color(0xFFC084FC), const Color(0xFFFBCFE8), const Color(0xFFE879F9)];
//     for (int i = 0; i < 40; i++) {
//       _petals.add(_Petal(
//         x: _rng.nextDouble() * 420, y: _rng.nextDouble() * 1200,
//         vy: 0.2 + _rng.nextDouble() * 0.5,
//         radius: _rng.nextDouble() * 6 + 2.5,
//         opacity: 0.06 + _rng.nextDouble() * 0.15,
//         wobble: _rng.nextDouble() * math.pi * 2,
//         wobbleSpeed: 0.4 + _rng.nextDouble() * 0.8,
//         color: colors[_rng.nextInt(colors.length)],
//       ));
//     }
//   }
//
//   void _floatPetals() {
//     for (final p in _petals) {
//       p.y -= p.vy;
//       if (p.y < -20) p.y = 1200;
//     }
//     if (mounted) setState(() {});
//   }
//
//   @override
//   void dispose() {
//     _waveCtrl.dispose();
//     _petalCtrl.dispose();
//     _entranceCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFDF6FF),
//       body: Stack(fit: StackFit.expand, children: [
//         // Gradient base
//         Container(
//             height: double.infinity,
//             width: double.infinity,
//             decoration: const BoxDecoration(
//
//           // gradient: LinearGradient(
//           //   begin: Alignment.topCenter,
//           //   end: Alignment.bottomCenter,
//           //   colors: [Color(0xFFFDF6FF), Color(0xFFFAF0FF), Color(0xFFF5E6FF)],
//           // ),
//             image: DecorationImage(image: AssetImage('assets/images/w1.jpg'))
//
//         )),
//
//         // Animated waves
//         AnimatedBuilder(
//           animation: _waveCtrl,
//           builder: (_, __) => CustomPaint(
//             painter: WavePainter(_waveCtrl.value * 2 * math.pi),
//             size: Size.infinite,
//           ),
//         ),
//
//         // Floating petals
//         AnimatedBuilder(
//           animation: _petalCtrl,
//           builder: (_, __) => CustomPaint(
//             painter: PetalPainter(petals: _petals,
//                 tick: _petalCtrl.value * 2 * math.pi),
//             size: Size.infinite,
//           ),
//         ),
//
//         // Dot grid
//         CustomPaint(painter: _DotGridPainter(), size: Size.infinite),
//
//         // Content
//         SafeArea(
//           child: FadeTransition(
//             opacity: _entranceFade,
//             child: SlideTransition(
//               position: _entranceSlide,
//               child: ScaleTransition(
//                 scale: _entranceScale,
//                 child: SingleChildScrollView(
//                   physics: const BouncingScrollPhysics(),
//                   child: Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Header with gradient greeting
//                         Container(
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight,
//                               colors: [
//                                 const Color(0xFFD946EF).withOpacity(0.15),
//                                 const Color(0xFF9333EA).withOpacity(0.1),
//                               ],
//                             ),
//                             borderRadius: BorderRadius.circular(28),
//                             border: Border.all(
//                               color: const Color(0xFFEDE9FE),
//                               width: 1,
//                             ),
//                           ),
//                           child: Row(
//                             children: [
//                               Container(
//                                 decoration: BoxDecoration(
//                                   gradient: const LinearGradient(
//                                     begin: Alignment.topLeft,
//                                     end: Alignment.bottomRight,
//                                     colors: [Color(0xFFD946EF), Color(0xFF9333EA)],
//                                   ),
//                                   shape: BoxShape.circle,
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: const Color(0xFFD946EF).withOpacity(0.3),
//                                       blurRadius: 15,
//                                       spreadRadius: 2,
//                                     ),
//                                   ],
//                                 ),
//                                 child: const CircleAvatar(
//                                   radius: 30,
//                                   backgroundColor: Colors.transparent,
//                                   child: Icon(
//                                     Icons.person_rounded,
//                                     size: 35,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 16),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: const [
//                                     Text(
//                                       'Welcome back!',
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Color(0xFF64748B),
//                                         fontWeight: FontWeight.w500,
//                                       ),
//                                     ),
//                                     Text(
//                                       'Hi User',
//                                       style: TextStyle(
//                                         fontSize: 24,
//                                         fontWeight: FontWeight.bold,
//                                         color: Color(0xFF1F2937),
//                                         letterSpacing: -0.5,
//                                       ),
//                                     ),
//                                     SizedBox(height: 4),
//                                     Text(
//                                       'What would you like to do today?',
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         color: Color(0xFF94A3B8),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//
//                         const SizedBox(height: 28),
//
//                         // Quick Actions Title
//                         Row(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.all(8),
//                               decoration: BoxDecoration(
//                                 gradient: const LinearGradient(
//                                   colors: [Color(0xFFD946EF), Color(0xFF9333EA)],
//                                 ),
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: const Icon(
//                                 Icons.flash_on_rounded,
//                                 size: 18,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             const SizedBox(width: 12),
//                             const Text(
//                               'Quick Actions',
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color(0xFF1F2937),
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 20),
//
//                         // Grid of Action Cards
//                         GridView.count(
//                           shrinkWrap: true,
//                           physics: const NeverScrollableScrollPhysics(),
//                           crossAxisCount: 2,
//                           crossAxisSpacing: 16,
//                           mainAxisSpacing: 16,
//                           childAspectRatio: 0.85,
//                           children: [
//                             ActionCard(
//                               title: 'View Profile',
//                               color: const Color(0xFFD946EF),
//                               icon: Icons.person_outline_rounded,
//                               gradientColors: const [Color(0xFFD946EF), Color(0xFF9333EA)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => ViewProfilePage(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Add Guardian',
//                               color: const Color(0xFFF97316),
//                               icon: Icons.person_add_alt_rounded,
//                               gradientColors: const [Color(0xFFF97316), Color(0xFFF59E0B)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => addguardian(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'View Guardian',
//                               color: const Color(0xFF06B6D4),
//                               icon: Icons.family_restroom_rounded,
//                               gradientColors: const [Color(0xFF06B6D4), Color(0xFF0891B2)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => viewguardian(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Safe Zones',
//                               color: const Color(0xFF10B981),
//                               icon: Icons.location_on_rounded,
//                               gradientColors: const [Color(0xFF10B981), Color(0xFF059669)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => user_viewzone(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Motivation',
//                               color: const Color(0xFF8B5CF6),
//                               icon: Icons.psychology_rounded,
//                               gradientColors: const [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => userviewmotivation(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Safety Rules',
//                               color: const Color(0xFFEC489A),
//                               icon: Icons.gavel_rounded,
//                               gradientColors: const [Color(0xFFEC489A), Color(0xFFDB2777)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => userviewrule(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Police Stations',
//                               color: const Color(0xFF3B82F6),
//                               icon: Icons.local_police_rounded,
//                               gradientColors: const [Color(0xFF3B82F6), Color(0xFF1E40AF)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => user_policestation(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'My Reports',
//                               color: const Color(0xFF14B8A6),
//                               icon: Icons.receipt_rounded,
//                               gradientColors: const [Color(0xFF14B8A6), Color(0xFF0D9488)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => userviewsendreport(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Safety Officers',
//                               color: const Color(0xFFA855F7),
//                               icon: Icons.badge_rounded,
//                               gradientColors: const [Color(0xFFA855F7), Color(0xFF7C3AED)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => user_womensafety(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Complaints',
//                               color: const Color(0xFFEF4444),
//                               icon: Icons.feedback_rounded,
//                               gradientColors: const [Color(0xFFEF4444), Color(0xFFDC2626)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => userview_reply(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Change Password',
//                               color: const Color(0xFF6366F1),
//                               icon: Icons.lock_reset_rounded,
//                               gradientColors: const [Color(0xFF6366F1), Color(0xFF4F46E5)],
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => userchangepassword(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Logout',
//                               color: const Color(0xFFDC2626),
//                               icon: Icons.logout_rounded,
//                               gradientColors: const [Color(0xFFDC2626), Color(0xFFB91C1C)],
//                               onTap: () {
//                                 showDialog(
//                                   context: context,
//                                   builder: (context) => AlertDialog(
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(24),
//                                     ),
//                                     title: const Text('Logout'),
//                                     content: const Text('Are you sure you want to logout?'),
//                                     actions: [
//                                       TextButton(
//                                         onPressed: () => Navigator.pop(context),
//                                         child: const Text('Cancel'),
//                                       ),
//                                       ElevatedButton(
//                                         onPressed: () {
//                                           Navigator.pop(context);
//                                           Navigator.pushReplacement(
//                                             context,
//                                             MaterialPageRoute(builder: (context) => login(title: '')),
//                                           );
//                                         },
//                                         style: ElevatedButton.styleFrom(
//                                           backgroundColor: const Color(0xFFDC2626),
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius: BorderRadius.circular(12),
//                                           ),
//                                         ),
//                                         child: const Text('Logout'),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               },
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 20),
//
//                         // Footer
//                         Center(
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.8),
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: const Text(
//                               'Your safety is our priority 💜',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Color(0xFFD946EF),
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ),
//
//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ]),
//     );
//   }
// }
//
// class ActionCard extends StatelessWidget {
//   final String title;
//   final Color color;
//   final IconData icon;
//   final VoidCallback? onTap;
//   final List<Color> gradientColors;
//
//   const ActionCard({
//     super.key,
//     required this.title,
//     required this.color,
//     required this.icon,
//     this.onTap,
//     required this.gradientColors,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Colors.white.withOpacity(0.10),
//               Colors.white.withOpacity(0.20),
//             ],
//           ),
//           borderRadius: BorderRadius.circular(24),
//           border: Border.all(
//             color: color.withOpacity(0.3),
//             width: 1.5,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: color.withOpacity(0.1),
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//               spreadRadius: 1,
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               width: 60,
//               height: 60,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: gradientColors,
//                 ),
//                 shape: BoxShape.circle,
//                 boxShadow: [
//                   BoxShadow(
//                     color: color.withOpacity(0.4),
//                     blurRadius: 12,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Icon(
//                 icon,
//                 size: 30,
//                 color: Colors.white,
//               ),
//             ),
//             const SizedBox(height: 12),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8),
//               child: Text(
//                 title,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: const Color(0xFF1F2937),
//                   letterSpacing: 0.3,
//                 ),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




// import 'dart:math' as math;
// import 'package:flutter/material.dart';
// import 'package:womensafety/user/sendreport.dart';
// import 'package:womensafety/user/view_reply.dart';
// import 'package:womensafety/user/viewguardian.dart';
// import 'package:womensafety/user/viewmotivationvideo.dart';
// import 'package:womensafety/user/viewpolicestation.dart';
// import 'package:womensafety/user/viewprofile.dart';
// import 'package:womensafety/user/viewrule.dart';
// import 'package:womensafety/user/viewsendreport.dart';
// import 'package:womensafety/user/viewwomensafety.dart';
// import 'package:womensafety/user/viewzone.dart';
// import '../login.dart';
// import 'addguardian.dart';
// import 'changepassword.dart';
//
// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: user_newhome(),
//   ));
// }
//
// // ─── Floating Petal ───────────────────────────────────────────────────────────
// class _Petal {
//   double x, y, vy, radius, opacity, wobble, wobbleSpeed;
//   Color color;
//   _Petal({
//     required this.x, required this.y, required this.vy,
//     required this.radius, required this.opacity,
//     required this.wobble, required this.wobbleSpeed, required this.color,
//   });
// }
//
// class PetalPainter extends CustomPainter {
//   final List<_Petal> petals;
//   final double tick;
//   PetalPainter({required this.petals, required this.tick});
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     for (final p in petals) {
//       final dx = math.sin(tick * p.wobbleSpeed + p.wobble) * 18;
//       canvas.drawCircle(
//         Offset(p.x + dx, p.y), p.radius,
//         Paint()..color = p.color.withOpacity(p.opacity),
//       );
//     }
//   }
//
//   @override
//   bool shouldRepaint(_) => true;
// }
//
// // ─── Wave Painter ─────────────────────────────────────────────────────────────
// class WavePainter extends CustomPainter {
//   final double phase;
//   WavePainter(this.phase);
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     void drawWave(double heightFactor, Color color) {
//       final path = Path();
//       path.moveTo(0, size.height);
//       for (double x = 0; x <= size.width; x += 4) {
//         final y = size.height * heightFactor +
//             math.sin((x / size.width * 2 * math.pi) + phase) * 26 +
//             math.sin((x / size.width * 3.5 * math.pi) + phase * 1.2) * 12;
//         path.lineTo(x, y);
//       }
//       path.lineTo(size.width, size.height);
//       path.close();
//       canvas.drawPath(path, Paint()..color = color);
//     }
//
//     drawWave(0.70, const Color(0xFFF3E8FF).withOpacity(0.65));
//     drawWave(0.78, const Color(0xFFFCE7F3).withOpacity(0.50));
//     drawWave(0.86, const Color(0xFFEDE9FE).withOpacity(0.38));
//   }
//
//   @override
//   bool shouldRepaint(_) => true;
// }
//
// // ─── Dot Grid ─────────────────────────────────────────────────────────────────
// class _DotGridPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()..color = const Color(0xFFD946EF).withOpacity(0.055);
//     for (double x = 0; x < size.width; x += 28) {
//       for (double y = 0; y < size.height; y += 28) {
//         canvas.drawCircle(Offset(x, y), 1.4, p);
//       }
//     }
//   }
//   @override
//   bool shouldRepaint(_) => false;
// }
//
// class user_newhome extends StatefulWidget {
//   const user_newhome({super.key});
//
//   @override
//   State<user_newhome> createState() => _user_newhomeState();
// }
//
// class _user_newhomeState extends State<user_newhome> with TickerProviderStateMixin {
//   late AnimationController _waveCtrl, _petalCtrl, _entranceCtrl;
//   late Animation<double> _entranceFade, _entranceScale;
//   late Animation<Offset> _entranceSlide;
//
//   final List<_Petal> _petals = [];
//   final math.Random _rng = math.Random();
//
//   @override
//   void initState() {
//     super.initState();
//     _waveCtrl = AnimationController(vsync: this,
//         duration: const Duration(seconds: 5))..repeat();
//     _petalCtrl = AnimationController(vsync: this,
//         duration: const Duration(seconds: 8))..repeat();
//     _entranceCtrl = AnimationController(vsync: this,
//         duration: const Duration(milliseconds: 1000));
//
//     _entranceFade = Tween<double>(begin: 0, end: 1).animate(
//         CurvedAnimation(parent: _entranceCtrl,
//             curve: const Interval(0, 0.65, curve: Curves.easeOut)));
//     _entranceSlide = Tween<Offset>(
//         begin: const Offset(0, 0.35), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _entranceCtrl,
//         curve: const Interval(0.1, 0.9, curve: Curves.easeOutCubic)));
//     _entranceScale = Tween<double>(begin: 0.85, end: 1.0).animate(
//         CurvedAnimation(parent: _entranceCtrl,
//             curve: const Interval(0.1, 0.85, curve: Curves.easeOutBack)));
//
//     _spawnPetals();
//     _petalCtrl.addListener(_floatPetals);
//     _entranceCtrl.forward();
//   }
//
//   void _spawnPetals() {
//     final colors = [const Color(0xFFF0ABFC), const Color(0xFFFDA4AF),
//       const Color(0xFFC084FC), const Color(0xFFFBCFE8), const Color(0xFFE879F9)];
//     for (int i = 0; i < 40; i++) {
//       _petals.add(_Petal(
//         x: _rng.nextDouble() * 420, y: _rng.nextDouble() * 1200,
//         vy: 0.2 + _rng.nextDouble() * 0.5,
//         radius: _rng.nextDouble() * 6 + 2.5,
//         opacity: 0.06 + _rng.nextDouble() * 0.15,
//         wobble: _rng.nextDouble() * math.pi * 2,
//         wobbleSpeed: 0.4 + _rng.nextDouble() * 0.8,
//         color: colors[_rng.nextInt(colors.length)],
//       ));
//     }
//   }
//
//   void _floatPetals() {
//     for (final p in _petals) {
//       p.y -= p.vy;
//       if (p.y < -20) p.y = 1200;
//     }
//     if (mounted) setState(() {});
//   }
//
//   @override
//   void dispose() {
//     _waveCtrl.dispose();
//     _petalCtrl.dispose();
//     _entranceCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFDF6FF),
//       body: Stack(fit: StackFit.expand, children: [
//         // Full Screen Background Image
//         Container(
//           decoration: const BoxDecoration(
//             image: DecorationImage(
//               image: AssetImage('assets/images/w1.jpg'),
//               fit: BoxFit.cover,
//             ),
//           ),
//         ),
//
//         // Dark overlay for better readability
//         Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [
//                 Colors.black.withOpacity(0.3),
//                 Colors.black.withOpacity(0.2),
//                 Colors.black.withOpacity(0.25),
//               ],
//             ),
//           ),
//         ),
//
//         // Animated waves (with reduced opacity for background visibility)
//         AnimatedBuilder(
//           animation: _waveCtrl,
//           builder: (_, __) => CustomPaint(
//             painter: WavePainter(_waveCtrl.value * 2 * math.pi),
//             size: Size.infinite,
//           ),
//         ),
//
//         // Floating petals
//         AnimatedBuilder(
//           animation: _petalCtrl,
//           builder: (_, __) => CustomPaint(
//             painter: PetalPainter(petals: _petals,
//                 tick: _petalCtrl.value * 2 * math.pi),
//             size: Size.infinite,
//           ),
//         ),
//
//         // Dot grid
//         CustomPaint(painter: _DotGridPainter(), size: Size.infinite),
//
//         // Content
//         SafeArea(
//           child: FadeTransition(
//             opacity: _entranceFade,
//             child: SlideTransition(
//               position: _entranceSlide,
//               child: ScaleTransition(
//                 scale: _entranceScale,
//                 child: SingleChildScrollView(
//                   physics: const BouncingScrollPhysics(),
//                   child: Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Header with gradient greeting (glass effect)
//                         Container(
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight,
//                               colors: [
//                                 Colors.white.withOpacity(0.2),
//                                 Colors.white.withOpacity(0.15),
//                               ],
//                             ),
//                             borderRadius: BorderRadius.circular(28),
//                             border: Border.all(
//                               color: Colors.white.withOpacity(0.3),
//                               width: 1,
//                             ),
//                             // backdropFilter: BlurFilter.blur(sigmaX: 10, sigmaY: 10),
//                           ),
//                           child: Row(
//                             children: [
//                               Container(
//                                 decoration: BoxDecoration(
//                                   gradient: const LinearGradient(
//                                     begin: Alignment.topLeft,
//                                     end: Alignment.bottomRight,
//                                     colors: [Color(0xFFD946EF), Color(0xFF9333EA)],
//                                   ),
//                                   shape: BoxShape.circle,
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: const Color(0xFFD946EF).withOpacity(0.5),
//                                       blurRadius: 20,
//                                       spreadRadius: 2,
//                                     ),
//                                   ],
//                                 ),
//                                 child: const CircleAvatar(
//                                   radius: 30,
//                                   backgroundColor: Colors.transparent,
//                                   child: Icon(
//                                     Icons.person_rounded,
//                                     size: 35,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 16),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: const [
//                                     Text(
//                                       'Welcome back!',
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Colors.white70,
//                                         fontWeight: FontWeight.w500,
//                                       ),
//                                     ),
//                                     Text(
//                                       'Hi User',
//                                       style: TextStyle(
//                                         fontSize: 24,
//                                         fontWeight: FontWeight.bold,
//                                         color: Colors.white,
//                                         letterSpacing: -0.5,
//                                       ),
//                                     ),
//                                     SizedBox(height: 4),
//                                     Text(
//                                       'What would you like to do today?',
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         color: Colors.white70,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//
//                         const SizedBox(height: 28),
//
//                         // Quick Actions Title
//                         Row(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.all(8),
//                               decoration: BoxDecoration(
//                                 gradient: const LinearGradient(
//                                   colors: [Color(0xFFD946EF), Color(0xFF9333EA)],
//                                 ),
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: const Icon(
//                                 Icons.flash_on_rounded,
//                                 size: 18,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             const SizedBox(width: 12),
//                             const Text(
//                               'Quick Actions',
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 20),
//
//                         // Grid of Action Cards
//                         GridView.count(
//                           shrinkWrap: true,
//                           physics: const NeverScrollableScrollPhysics(),
//                           crossAxisCount: 2,
//                           crossAxisSpacing: 16,
//                           mainAxisSpacing: 16,
//                           childAspectRatio: 0.85,
//                           children: [
//                             ActionCard(
//                               title: 'View Profile',
//                               color: const Color(0xFFD946EF),
//                               icon: Icons.person_outline_rounded,
//                               gradientColors: const [Color(0xFFD946EF), Color(0xFF9333EA)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => ViewProfilePage(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Add Guardian',
//                               color: const Color(0xFFF97316),
//                               icon: Icons.person_add_alt_rounded,
//                               gradientColors: const [Color(0xFFF97316), Color(0xFFF59E0B)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => addguardian(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'View Guardian',
//                               color: const Color(0xFF06B6D4),
//                               icon: Icons.family_restroom_rounded,
//                               gradientColors: const [Color(0xFF06B6D4), Color(0xFF0891B2)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => viewguardian(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Safe Zones',
//                               color: const Color(0xFF10B981),
//                               icon: Icons.location_on_rounded,
//                               gradientColors: const [Color(0xFF10B981), Color(0xFF059669)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => user_viewzone(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Motivation',
//                               color: const Color(0xFF8B5CF6),
//                               icon: Icons.psychology_rounded,
//                               gradientColors: const [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => userviewmotivation(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Safety Rules',
//                               color: const Color(0xFFEC489A),
//                               icon: Icons.gavel_rounded,
//                               gradientColors: const [Color(0xFFEC489A), Color(0xFFDB2777)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => userviewrule(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Police Stations',
//                               color: const Color(0xFF3B82F6),
//                               icon: Icons.local_police_rounded,
//                               gradientColors: const [Color(0xFF3B82F6), Color(0xFF1E40AF)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => user_policestation(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'My Reports',
//                               color: const Color(0xFF14B8A6),
//                               icon: Icons.receipt_rounded,
//                               gradientColors: const [Color(0xFF14B8A6), Color(0xFF0D9488)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => userviewsendreport(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Safety Officers',
//                               color: const Color(0xFFA855F7),
//                               icon: Icons.badge_rounded,
//                               gradientColors: const [Color(0xFFA855F7), Color(0xFF7C3AED)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => user_womensafety(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Complaints',
//                               color: const Color(0xFFEF4444),
//                               icon: Icons.feedback_rounded,
//                               gradientColors: const [Color(0xFFEF4444), Color(0xFFDC2626)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => userview_reply(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Change Password',
//                               color: const Color(0xFF6366F1),
//                               icon: Icons.lock_reset_rounded,
//                               gradientColors: const [Color(0xFF6366F1), Color(0xFF4F46E5)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => userchangepassword(title: '')),
//                                 );
//                               },
//                             ),
//                             ActionCard(
//                               title: 'Logout',
//                               color: const Color(0xFFDC2626),
//                               icon: Icons.logout_rounded,
//                               gradientColors: const [Color(0xFFDC2626), Color(0xFFB91C1C)],
//                               iconColor: Colors.white,
//                               onTap: () {
//                                 showDialog(
//                                   context: context,
//                                   builder: (context) => AlertDialog(
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(24),
//                                     ),
//                                     title: const Text('Logout'),
//                                     content: const Text('Are you sure you want to logout?'),
//                                     actions: [
//                                       TextButton(
//                                         onPressed: () => Navigator.pop(context),
//                                         child: const Text('Cancel'),
//                                       ),
//                                       ElevatedButton(
//                                         onPressed: () {
//                                           Navigator.pop(context);
//                                           Navigator.pushReplacement(
//                                             context,
//                                             MaterialPageRoute(builder: (context) => login(title: '')),
//                                           );
//                                         },
//                                         style: ElevatedButton.styleFrom(
//                                           backgroundColor: const Color(0xFFDC2626),
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius: BorderRadius.circular(12),
//                                           ),
//                                         ),
//                                         child: const Text('Logout'),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               },
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 20),
//
//                         // Footer
//                         Center(
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                             decoration: BoxDecoration(
//                               color: Colors.black.withOpacity(0.5),
//                               borderRadius: BorderRadius.circular(20),
//                               // backdropFilter: BlurFilter.blur(sigmaX: 10, sigmaY: 10),
//                             ),
//                             child: const Text(
//                               'Your safety is our priority 💜',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ),
//
//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ]),
//     );
//   }
// }
//
// class ActionCard extends StatelessWidget {
//   final String title;
//   final Color color;
//   final IconData icon;
//   final VoidCallback? onTap;
//   final List<Color> gradientColors;
//   final Color iconColor;
//
//   const ActionCard({
//     super.key,
//     required this.title,
//     required this.color,
//     required this.icon,
//     this.onTap,
//     required this.gradientColors,
//     this.iconColor = Colors.white,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Colors.white.withOpacity(0.15),
//               Colors.white.withOpacity(0.1),
//             ],
//           ),
//           borderRadius: BorderRadius.circular(24),
//           border: Border.all(
//             color: color.withOpacity(0.5),
//             width: 1.5,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: color.withOpacity(0.3),
//               blurRadius: 15,
//               offset: const Offset(0, 6),
//               spreadRadius: 1,
//             ),
//           ],
//           // backdropFilter: BlurFilter.blur(sigmaX: 8, sigmaY: 8),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               width: 60,
//               height: 60,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: gradientColors,
//                 ),
//                 shape: BoxShape.circle,
//                 boxShadow: [
//                   BoxShadow(
//                     color: color.withOpacity(0.5),
//                     blurRadius: 15,
//                     offset: const Offset(0, 6),
//                   ),
//                 ],
//               ),
//               child: Icon(
//                 icon,
//                 size: 30,
//                 color: iconColor,
//               ),
//             ),
//             const SizedBox(height: 12),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8),
//               child: Text(
//                 title,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.white,
//                   letterSpacing: 0.3,
//                 ),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:womensafety/user/sendreport.dart';
import 'package:womensafety/user/settings.dart';
import 'package:womensafety/user/unSafezone.dart';
import 'package:womensafety/user/view_reply.dart';
import 'package:womensafety/user/viewguardian.dart';
import 'package:womensafety/user/viewhelpline.dart';
import 'package:womensafety/user/viewmotivationvideo.dart';
import 'package:womensafety/user/viewpolicestation.dart';
import 'package:womensafety/user/viewprofile.dart';
import 'package:womensafety/user/viewrule.dart';
import 'package:womensafety/user/viewsendreport.dart';
import 'package:womensafety/user/viewwomensafety.dart';
import 'package:womensafety/user/viewzone.dart';
import 'package:http/http.dart' as http;
import '../login.dart';
import 'addguardian.dart';
import 'changepassword.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:location/location.dart';
void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: user_newhome(),
  ));
}

// ─── Floating Petal ───────────────────────────────────────────────────────────
class _Petal {
  double x, y, vy, radius, opacity, wobble, wobbleSpeed;
  Color color;
  _Petal({
    required this.x, required this.y, required this.vy,
    required this.radius, required this.opacity,
    required this.wobble, required this.wobbleSpeed, required this.color,
  });
}

class PetalPainter extends CustomPainter {
  final List<_Petal> petals;
  final double tick;
  PetalPainter({required this.petals, required this.tick});

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in petals) {
      final dx = math.sin(tick * p.wobbleSpeed + p.wobble) * 18;
      canvas.drawCircle(
        Offset(p.x + dx, p.y), p.radius,
        Paint()..color = p.color.withOpacity(p.opacity),
      );
    }
  }

  @override
  bool shouldRepaint(_) => true;
}

// ─── Wave Painter ─────────────────────────────────────────────────────────────
class WavePainter extends CustomPainter {
  final double phase;
  WavePainter(this.phase);

  @override
  void paint(Canvas canvas, Size size) {
    void drawWave(double heightFactor, Color color) {
      final path = Path();
      path.moveTo(0, size.height);
      for (double x = 0; x <= size.width; x += 4) {
        final y = size.height * heightFactor +
            math.sin((x / size.width * 2 * math.pi) + phase) * 26 +
            math.sin((x / size.width * 3.5 * math.pi) + phase * 1.2) * 12;
        path.lineTo(x, y);
      }
      path.lineTo(size.width, size.height);
      path.close();
      canvas.drawPath(path, Paint()..color = color);
    }

    drawWave(0.70, const Color(0xFFF3E8FF).withOpacity(0.65));
    drawWave(0.78, const Color(0xFFFCE7F3).withOpacity(0.50));
    drawWave(0.86, const Color(0xFFEDE9FE).withOpacity(0.38));
  }

  @override
  bool shouldRepaint(_) => true;
}

// ─── Dot Grid ─────────────────────────────────────────────────────────────────
class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = const Color(0xFFD946EF).withOpacity(0.055);
    for (double x = 0; x < size.width; x += 28) {
      for (double y = 0; y < size.height; y += 28) {
        canvas.drawCircle(Offset(x, y), 1.4, p);
      }
    }
  }
  @override
  bool shouldRepaint(_) => false;
}

class user_newhome extends StatefulWidget {
  const user_newhome({super.key});

  @override
  State<user_newhome> createState() => _user_newhomeState();
}

class _user_newhomeState extends State<user_newhome> with TickerProviderStateMixin {
  late AnimationController _waveCtrl, _petalCtrl, _entranceCtrl;
  late Animation<double> _entranceFade, _entranceScale;
  late Animation<Offset> _entranceSlide;

  final List<_Petal> _petals = [];
  final math.Random _rng = math.Random();

  @override
  void initState() {
    super.initState();
    _send_data();
    _waveCtrl = AnimationController(vsync: this,
        duration: const Duration(seconds: 5))..repeat();
    _petalCtrl = AnimationController(vsync: this,
        duration: const Duration(seconds: 8))..repeat();
    _entranceCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 1000));

    _entranceFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _entranceCtrl,
            curve: const Interval(0, 0.65, curve: Curves.easeOut)));
    _entranceSlide = Tween<Offset>(
        begin: const Offset(0, 0.35), end: Offset.zero)
        .animate(CurvedAnimation(parent: _entranceCtrl,
        curve: const Interval(0.1, 0.9, curve: Curves.easeOutCubic)));
    _entranceScale = Tween<double>(begin: 0.85, end: 1.0).animate(
        CurvedAnimation(parent: _entranceCtrl,
            curve: const Interval(0.1, 0.85, curve: Curves.easeOutBack)));

    _spawnPetals();
    _petalCtrl.addListener(_floatPetals);
    _entranceCtrl.forward();
  }

  void _spawnPetals() {
    final colors = [const Color(0xFFF0ABFC), const Color(0xFFFDA4AF),
      const Color(0xFFC084FC), const Color(0xFFFBCFE8), const Color(0xFFE879F9)];
    for (int i = 0; i < 40; i++) {
      _petals.add(_Petal(
        x: _rng.nextDouble() * 420, y: _rng.nextDouble() * 1200,
        vy: 0.2 + _rng.nextDouble() * 0.5,
        radius: _rng.nextDouble() * 6 + 2.5,
        opacity: 0.06 + _rng.nextDouble() * 0.15,
        wobble: _rng.nextDouble() * math.pi * 2,
        wobbleSpeed: 0.4 + _rng.nextDouble() * 0.8,
        color: colors[_rng.nextInt(colors.length)],
      ));
    }
  }

  void _floatPetals() {
    for (final p in _petals) {
      p.y -= p.vy;
      if (p.y < -20) p.y = 1200;
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _waveCtrl.dispose();
    _petalCtrl.dispose();
    _entranceCtrl.dispose();
    super.dispose();
  }


  String name_ = "";
  String dob_ = "";
  String gender_ = "";
  String email_ = "";
  String phone_ = "";
  String place_ = "";
  String post_ = "";
  String state_ = "";
  String pincode_ = "";
  String city_ = "";
  String district_ = "";
  String image_ = "";
  String latitude_ = "";
  String longitude_ = "";

  void _send_data() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    String img = sh.getString('img_url').toString();

    final urls = Uri.parse('$url/userviewprofile_post/');
    try {
      final response = await http.post(urls, body: {
        'lid': lid
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String name = jsonDecode(response.body)['name'];
          String dob = jsonDecode(response.body)['dob'];
          String gender = jsonDecode(response.body)['gender'];
          String email = jsonDecode(response.body)['email'];
          String phone = jsonDecode(response.body)['phone'];
          String place = jsonDecode(response.body)['place'];
          String city = jsonDecode(response.body)['city'];
          String state = jsonDecode(response.body)['state'];
          String post = jsonDecode(response.body)['post'];
          String pincode = jsonDecode(response.body)['pincode'];
          String district = jsonDecode(response.body)['district'];
          String image = img + jsonDecode(response.body)['image'];
          String latitude = jsonDecode(response.body)['latitude'];
          String longitude = jsonDecode(response.body)['longitude'];

          setState(() {
            name_ = name;
            dob_ = dob;
            gender_ = gender;
            email_ = email;
            phone_ = phone;
            place_ = place;
            post_ = post;
            state_ = state;
            pincode_ = pincode;
            city_ = city;
            district_ = district;
            latitude_ = latitude;
            longitude_ = longitude;
            image_ = image;
          });
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6FF),
      body: Stack(fit: StackFit.expand, children: [
        // Full Screen Background Image
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/w1.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Dark overlay for better readability
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.3),
                Colors.black.withOpacity(0.2),
                Colors.black.withOpacity(0.25),
              ],
            ),
          ),
        ),

        // Animated waves (with reduced opacity for background visibility)
        AnimatedBuilder(
          animation: _waveCtrl,
          builder: (_, __) => CustomPaint(
            painter: WavePainter(_waveCtrl.value * 2 * math.pi),
            size: Size.infinite,
          ),
        ),

        // Floating petals
        AnimatedBuilder(
          animation: _petalCtrl,
          builder: (_, __) => CustomPaint(
            painter: PetalPainter(petals: _petals,
                tick: _petalCtrl.value * 2 * math.pi),
            size: Size.infinite,
          ),
        ),

        // Dot grid
        CustomPaint(painter: _DotGridPainter(), size: Size.infinite),

        // Content
        SafeArea(
          child: FadeTransition(
            opacity: _entranceFade,
            child: SlideTransition(
              position: _entranceSlide,
              child: ScaleTransition(
                scale: _entranceScale,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header with gradient greeting (glass effect)
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.white.withOpacity(0.2),
                                Colors.white.withOpacity(0.15),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child:Row(
                            crossAxisAlignment: CrossAxisAlignment.center, // Vertically center all children
                            children: [
                              Container(
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundColor: Colors.transparent,
                                  backgroundImage: NetworkImage(image_), // Better to use backgroundImage
                                  // If you need a child with Image widget:
                                  // child: CircleAvatar(
                                  //   backgroundColor: Colors.transparent,
                                  //   child: Image(image: NetworkImage(image_)),
                                  // )
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center, // Vertically center column content
                                  children: [
                                    Text(
                                      'Welcome back!',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white70,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      name_,
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Smart safety at your fingertips. Help is just one tap away.',
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ),

                        const SizedBox(height: 28),

                        // Quick Actions Title
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFB71C1C), Color(0xFFEF5350)],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.flash_on_rounded,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Quick Actions',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Grid of Action Cards
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.85,
                          children: [
                            ActionCard(
                              title: 'Profile',
                              color: const Color(0xFF9C27B0), // Changed to Purple
                              icon: Icons.person_outline_rounded,
                              gradientColors: const [Color(0xFF9C27B0), Color(0xFF7B1FA2)], // Purple shades
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => ViewProfilePage(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'Add Guardian',
                              color: const Color(0xFFF97316),
                              icon: Icons.person_add_alt_rounded,
                              gradientColors: const [Color(0xFFF97316), Color(0xFFF59E0B)],
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => addguardian(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'View Guardian',
                              color: const Color(0xFF06B6D4),
                              icon: Icons.family_restroom_rounded,
                              gradientColors: const [Color(0xFF06B6D4), Color(0xFF0891B2)],
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => viewguardian(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'View Helpline',
                              color: const Color(0xFF7C3AED),
                              icon: Icons.call,
                              gradientColors: const [Color(0xFFA855F7), Color(0xFF7C3AED)],

                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => viewhelpline(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'Safe Zones',
                              color: const Color(0xFF10B981),
                              icon: Icons.location_on_rounded,
                              gradientColors: const [Color(0xFF10B981), Color(0xFF059669)],
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => user_viewzone(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'UnSafe Zones',
                              color: const Color(0xFFEF4444),
                              icon: Icons.share_location,
                              gradientColors: const [Color(0xFFEF4444), Color(0xFFDC2626)],
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => addunsafezone(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'Motivation',
                              color: const Color(0xFFCDDC39),
                              icon: Icons.psychology_rounded,
                              gradientColors: const [Color(0xFFD4E157), Color(0xFFCDDC39)],
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => userviewmotivation(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'Safety Rules',
                              color: const Color(0xFFEC489A),
                              icon: Icons.gavel_rounded,
                              gradientColors: const [Color(0xFFEC489A), Color(0xFFDB2777)],
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => userviewrule(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'Police Stations',
                              color: const Color(0xff837717),
                              icon: Icons.local_police_rounded,
                              gradientColors: const [Color(0xff837717), Color(0xffcfd8dc)],
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => user_policestation(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'My Reports',
                              color: const Color(0xFF14B8A6),
                              icon: Icons.receipt_rounded,
                              gradientColors: const [Color(0xFF14B8A6), Color(0xFF0D9488)],
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => userviewsendreport(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'Safety Officers',
                              color: const Color(0xFFA855F7),
                              icon: Icons.badge_rounded,
                              gradientColors: const [Color(0xFFA855F7), Color(0xFF7C3AED)],
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => user_womensafety(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'Complaints',
                              color: const Color(0xFF3B82F6),
                              icon: Icons.feedback_rounded,
                              gradientColors: const [Color(0xFF3B82F6), Color(0xFF1E40AF)],
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => userview_reply(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'Change Password',
                              color: const Color(0xFF8BC34A), // Changed to Blue
                              icon: Icons.lock,
                              gradientColors: const [Color(0xFFAED581), Color(0xFF8BC34A)], // Blue shades
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => userchangepassword(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'Settings',
                              color: Color(0xFF00BCD4),
                              // color: const Color(0xFF2196F3), // Changed to Blue
                              icon: Icons.settings,
                              gradientColors: const [Color(0xFF80DEEA), Color(0xFF00BCD4)], // Blue shades
                              iconColor: Colors.white,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => settings(title: '')),
                                );
                              },
                            ),
                            ActionCard(
                              title: 'SOS Alert',
                              color: const Color(0xFFEF4444), // Changed to Blue
                              icon: Icons.add_alert_outlined,
                              // gradientColors: const [Color(0xFF2196F3), Color(0xFF1976D2)], // Blue shades
                              gradientColors: const [Color(0xFFEF4444), Color(0xFFDC2626)], // Blue shades
                              iconColor: Colors.white,
                              onTap: () async {




                                  SharedPreferences sh = await SharedPreferences.getInstance();
                                  Location location = Location();

                                  bool serviceEnabled;
                                  PermissionStatus permissionGranted;

                                  serviceEnabled = await location.serviceEnabled();
                                  if (!serviceEnabled) {
                                    serviceEnabled = await location.requestService();
                                    if (!serviceEnabled) {
                                      print("Location service not enabled");
                                      return;
                                    }
                                  }

                                  permissionGranted = await location.hasPermission();
                                  if (permissionGranted == PermissionStatus.denied) {
                                    permissionGranted = await location.requestPermission();
                                    if (permissionGranted != PermissionStatus.granted) {
                                      print("Location permission denied");
                                      return;
                                    }
                                  }

                                  LocationData locationData = await location.getLocation();

                                  double? lat = locationData.latitude;
                                  double? long = locationData.longitude;

                                  if (lat != null && long != null) {
                                    sh.setString('lat', lat.toString());
                                    sh.setString('long', long.toString());
                                  }




                                String? url = sh.getString('url');
                                String? lid = sh.getString('lid');

                                if (url == null) {
                                  Fluttertoast.showToast(msg: "Server URL not found.");

                                  return;
                                }

                                final uri = Uri.parse('$url/add_sos/');
                                var request = http.MultipartRequest('POST', uri);
                                request.fields['lid'] = lid!;
                                request.fields['latitude'] = lat.toString();
                                request.fields['longitude'] = long.toString();


                                try {
                                  var response = await request.send();
                                  var respStr = await response.stream.bytesToString();
                                  var data = jsonDecode(respStr);

                                  if (response.statusCode == 200 && data['status'] == 'ok') {
                                    // Show success dialog
                                    Fluttertoast.showToast(msg: "Submission send sucessfully.");
                                  } else {
                                    Fluttertoast.showToast(msg: "Submission failed.");

                                  }
                                } catch (e) {
                                  Fluttertoast.showToast(msg: "Error: $e");

                                }

                              },
                            ),
                            ActionCard(
                              title: 'Logout',
                              color: const Color(0xFF9E9E9E), // Changed to Gray
                              icon: Icons.logout_rounded,
                              gradientColors: const [Color(0xFF9E9E9E), Color(0xFF757575)], // Gray shades
                              iconColor: Colors.white,
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    title: const Text('Logout'),
                                    content: const Text('Are you sure you want to logout?'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text('Cancel'),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                          Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(builder: (context) => login(title: '')),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xFF9E9E9E),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                        ),
                                        child: const Text('Logout'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Footer
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Your safety is our priority 💜',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

class ActionCard extends StatelessWidget {
  final String title;
  final Color color;
  final IconData icon;
  final VoidCallback? onTap;
  final List<Color> gradientColors;
  final Color iconColor;

  const ActionCard({
    super.key,
    required this.title,
    required this.color,
    required this.icon,
    this.onTap,
    required this.gradientColors,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withOpacity(0.15),
              Colors.white.withOpacity(0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: color.withOpacity(0.5),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 6),
              spreadRadius: 1,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: gradientColors,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.5),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Icon(
                icon,
                size: 30,
                color: iconColor,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 0.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}