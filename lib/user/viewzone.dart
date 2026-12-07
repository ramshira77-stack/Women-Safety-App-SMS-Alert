// // import 'dart:convert';
// //
// // import 'package:flutter/material.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:womensafety/user/addzone.dart';
// // import 'package:womensafety/user/editzone.dart';
// //
// // import 'newhome.dart';
// //
// // void main() {
// //   runApp(const ViewHouseApp());
// // }
// //
// // class ViewHouseApp extends StatelessWidget {
// //   const ViewHouseApp({Key? key}) : super(key: key);
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return const MaterialApp(
// //       home: user_viewzone(title: 'View Users'),
// //     );
// //   }
// // }
// //
// // class user_viewzone extends StatefulWidget {
// //   const user_viewzone({super.key, required this.title});
// //   final String title;
// //
// //   @override
// //   State<user_viewzone> createState() => _user_viewzoneState();
// // }
// //
// // class _user_viewzoneState extends State<user_viewzone> {
// //   List<Map<String, dynamic>> users = [];
// //   List<Map<String, dynamic>> filteredUsers = [];
// //   List<String> nameSuggestions = [];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     viewUsers("");
// //   }
// //
// //   Future<void> viewUsers(String searchValue) async {
// //     try {
// //       SharedPreferences sh = await SharedPreferences.getInstance();
// //       String urls = sh.getString('url') ?? '';
// //       String img = sh.getString('img_url') ?? '';
// //       String lid = sh.getString('lid') ?? '';
// //       String apiUrl = '$urls/viewsafezone_get/';
// //
// //       var response = await http.post(Uri.parse(apiUrl), body: {
// //         'lid':lid
// //       });
// //       var jsonData = json.decode(response.body);
// //
// //       if (jsonData['status'] == 'ok') {
// //         List<Map<String, dynamic>> tempList = [];
// //         for (var item in jsonData['data']) {
// //           tempList.add({
// //             'id': item['id'],
// //             'latitude': item['latitude'],
// //             'longitude': item['longitude'],
// //             'place_name': item['place_name'],
// //           });
// //         }
// //         setState(() {
// //           users = tempList;
// //           filteredUsers = tempList
// //               .where((user) =>
// //               user['place_name']
// //                   .toString()
// //                   .toLowerCase()
// //                   .contains(searchValue.toLowerCase()))
// //               .toList();
// //           nameSuggestions = users.map((e) => e['place_name'].toString()).toSet().toList();
// //         });
// //       }
// //     } catch (e) {
// //       print("Error fetching users: $e");
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return WillPopScope(
// //         onWillPop: () async {
// //       Navigator.pushReplacement(
// //         context,
// //         MaterialPageRoute(builder: (context) => const user_newhome()),
// //       );
// //       return false; // Prevent default pop
// //     },
// //     child:Scaffold(
// //       appBar: AppBar(
// //         backgroundColor: Color.fromARGB(255, 232, 177, 61),
// //         title: Text('Search by name'),
// //         // suggestions: nameSuggestions,
// //         // onSearch: (value) {
// //         //   setState(() {
// //         //     filteredUsers = users
// //         //         .where((user) => user['name']
// //         //         .toString()
// //         //         .toLowerCase()
// //         //         .contains(value.toLowerCase()))
// //         //         .toList();
// //         //   });
// //         // },
// //       ),
// //       body: ListView.builder(
// //         shrinkWrap: true,
// //         physics: BouncingScrollPhysics(),
// //         itemCount: filteredUsers.length,
// //         itemBuilder: (context, index) {
// //           final user = filteredUsers[index];
// //           return Card(
// //             margin: const EdgeInsets.all(10),
// //             elevation: 5,
// //             child: ListTile(
// //               title: Text(user['place_name'], style: TextStyle(fontWeight: FontWeight.bold)),
// //               subtitle: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text("latitude: ${user['latitude']}"),
// //                   Text("longitude: ${user['longitude']}"),
// //                   ElevatedButton(onPressed: ()async{
// //                     SharedPreferences sh=await SharedPreferences.getInstance();
// //                     sh.setString('zid', user['id'].toString());
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(builder: (context) => const editzone(title: '')),
// //                     );
// //                   }, child: Text('Edit')),
// //                   ElevatedButton(onPressed: ()async{
// //                     SharedPreferences sh=await SharedPreferences.getInstance();
// //                     String? url = sh.getString('url');
// //                     String? lid = sh.getString('lid');
// //
// //                     if (url == null) {
// //                       Fluttertoast.showToast(msg: "Server URL not found.");
// //                       return;
// //                     }
// //
// //                     final uri = Uri.parse('$url/delete_zone/');
// //                     var request = http.MultipartRequest('POST', uri);
// //
// //                     request.fields['zid'] = user['id'].toString();
// //
// //                     try {
// //                       var response = await request.send();
// //                       var respStr = await response.stream.bytesToString();
// //                       var data = jsonDecode(respStr);
// //
// //                       if (response.statusCode == 200 && data['status'] == 'ok') {
// //                         Fluttertoast.showToast(msg: "Deleted successfully.");
// //                         Navigator.push(
// //                           context,
// //                           MaterialPageRoute(builder: (context) => const user_viewzone(title: '')),
// //                         );
// //                       } else {
// //                         Fluttertoast.showToast(msg: "Submission failed.");
// //                       }
// //                     } catch (e) {
// //                       Fluttertoast.showToast(msg: "Error: $e");
// //                     }
// //                   }, child: Text('Delete')),
// //                 ],
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //       floatingActionButton: FloatingActionButton(onPressed: (){
// //
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (context) => const addzone(title: '')),
// //         );
// //       },child: Icon(Icons.add),),
// //     ));
// //   }
// // }
//
//
// import 'dart:math' as math;
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:womensafety/user/addzone.dart';
// import 'package:womensafety/user/editzone.dart';
// import 'newhome.dart';
//
// void main() {
//   runApp(const ViewHouseApp());
// }
//
// class ViewHouseApp extends StatelessWidget {
//   const ViewHouseApp({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: user_viewzone(title: 'Safe Zones'),
//     );
//   }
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
//     final p = Paint()..color = const Color(0xFF10B981).withOpacity(0.055);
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
// class user_viewzone extends StatefulWidget {
//   const user_viewzone({super.key, required this.title});
//   final String title;
//
//   @override
//   State<user_viewzone> createState() => _user_viewzoneState();
// }
//
// class _user_viewzoneState extends State<user_viewzone> with TickerProviderStateMixin {
//   List<Map<String, dynamic>> users = [];
//   List<Map<String, dynamic>> filteredUsers = [];
//   TextEditingController _searchController = TextEditingController();
//   bool _isLoading = true;
//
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
//     viewUsers("");
//   }
//
//   void _spawnPetals() {
//     final colors = [const Color(0xFFA7F3D0), const Color(0xFF6EE7B7),
//       const Color(0xFF34D399), const Color(0xFF10B981), const Color(0xFF059669)];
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
//     _searchController.dispose();
//     super.dispose();
//   }
//
//   Future<void> viewUsers(String searchValue) async {
//     setState(() => _isLoading = true);
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//       String apiUrl = '$urls/viewsafezone_get/';
//
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'lid': lid
//       });
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'],
//             'latitude': item['latitude'],
//             'longitude': item['longitude'],
//             'place_name': item['place_name'],
//           });
//         }
//         setState(() {
//           users = tempList;
//           filteredUsers = tempList
//               .where((user) =>
//               user['place_name']
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchValue.toLowerCase()))
//               .toList();
//         });
//       }
//     } catch (e) {
//       print("Error fetching users: $e");
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }
//
//   void _searchZones(String query) {
//     setState(() {
//       filteredUsers = users
//           .where((user) => user['place_name']
//           .toString()
//           .toLowerCase()
//           .contains(query.toLowerCase()))
//           .toList();
//     });
//   }
//
//   Future<void> _deleteZone(String zid, String placeName) async {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(24),
//         ),
//         title: const Text('Delete Safe Zone'),
//         content: Text('Are you sure you want to delete "$placeName"?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () async {
//               Navigator.pop(context);
//               setState(() => _isLoading = true);
//
//               SharedPreferences sh = await SharedPreferences.getInstance();
//               String? url = sh.getString('url');
//
//               if (url == null) {
//                 Fluttertoast.showToast(msg: "Server URL not found.");
//                 setState(() => _isLoading = false);
//                 return;
//               }
//
//               final uri = Uri.parse('$url/delete_zone/');
//               var request = http.MultipartRequest('POST', uri);
//               request.fields['zid'] = zid;
//
//               try {
//                 var response = await request.send();
//                 var respStr = await response.stream.bytesToString();
//                 var data = jsonDecode(respStr);
//
//                 if (response.statusCode == 200 && data['status'] == 'ok') {
//                   Fluttertoast.showToast(msg: "Safe zone deleted successfully.");
//                   viewUsers(_searchController.text);
//                 } else {
//                   Fluttertoast.showToast(msg: "Deletion failed.");
//                   setState(() => _isLoading = false);
//                 }
//               } catch (e) {
//                 Fluttertoast.showToast(msg: "Error: $e");
//                 setState(() => _isLoading = false);
//               }
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFFEF4444),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const user_newhome()),
//         );
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xFFFDF6FF),
//         body: Stack(fit: StackFit.expand, children: [
//           // Gradient base
//           Container(decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [Color(0xFFFDF6FF), Color(0xFFFAF0FF), Color(0xFFF5E6FF)],
//             ),
//           )),
//
//           // Animated waves
//           AnimatedBuilder(
//             animation: _waveCtrl,
//             builder: (_, __) => CustomPaint(
//               painter: WavePainter(_waveCtrl.value * 2 * math.pi),
//               size: Size.infinite,
//             ),
//           ),
//
//           // Floating petals
//           AnimatedBuilder(
//             animation: _petalCtrl,
//             builder: (_, __) => CustomPaint(
//               painter: PetalPainter(petals: _petals,
//                   tick: _petalCtrl.value * 2 * math.pi),
//               size: Size.infinite,
//             ),
//           ),
//
//           // Dot grid
//           CustomPaint(painter: _DotGridPainter(), size: Size.infinite),
//
//           // Content
//           SafeArea(
//             child: FadeTransition(
//               opacity: _entranceFade,
//               child: SlideTransition(
//                 position: _entranceSlide,
//                 child: ScaleTransition(
//                   scale: _entranceScale,
//                   child: Column(
//                     children: [
//                       // Header Section
//                       Container(
//                         padding: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                             colors: [
//                               Colors.white.withOpacity(0.95),
//                               Colors.white.withOpacity(0.9),
//                             ],
//                           ),
//                           borderRadius: const BorderRadius.only(
//                             bottomLeft: Radius.circular(32),
//                             bottomRight: Radius.circular(32),
//                           ),
//                           boxShadow: [
//                             BoxShadow(
//                               color: const Color(0xFF10B981).withOpacity(0.1),
//                               blurRadius: 20,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             // Back Button and Title
//                             Row(
//                               children: [
//                                 GestureDetector(
//                                   onTap: () {
//                                     Navigator.pushReplacement(
//                                       context,
//                                       MaterialPageRoute(builder: (context) => const user_newhome()),
//                                     );
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.all(10),
//                                     decoration: BoxDecoration(
//                                       color: const Color(0xFFECFDF5),
//                                       shape: BoxShape.circle,
//                                     ),
//                                     child: const Icon(Icons.arrow_back_ios_new,
//                                         size: 18, color: Color(0xFF10B981)),
//                                   ),
//                                 ),
//                                 const SizedBox(width: 16),
//                                 const Expanded(
//                                   child: Text(
//                                     'Safe Zones',
//                                     style: TextStyle(
//                                       fontSize: 24,
//                                       fontWeight: FontWeight.bold,
//                                       color: Color(0xFF1F2937),
//                                       letterSpacing: -0.5,
//                                     ),
//                                   ),
//                                 ),
//                                 Container(
//                                   padding: const EdgeInsets.all(10),
//                                   decoration: BoxDecoration(
//                                     gradient: const LinearGradient(
//                                       colors: [Color(0xFF10B981), Color(0xFF059669)],
//                                     ),
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: const Icon(
//                                     Icons.location_on_rounded,
//                                     size: 20,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 20),
//
//                             // Search Bar
//                             Container(
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFFF0FDF4),
//                                 borderRadius: BorderRadius.circular(20),
//                                 border: Border.all(
//                                   color: const Color(0xFFD1FAE5),
//                                   width: 1,
//                                 ),
//                               ),
//                               child: TextField(
//                                 controller: _searchController,
//                                 onChanged: _searchZones,
//                                 decoration: InputDecoration(
//                                   hintText: 'Search by place name...',
//                                   hintStyle: const TextStyle(
//                                     color: Color(0xFFA7F3D0),
//                                     fontSize: 14,
//                                   ),
//                                   prefixIcon: const Icon(
//                                     Icons.search_rounded,
//                                     color: Color(0xFF10B981),
//                                     size: 22,
//                                   ),
//                                   border: InputBorder.none,
//                                   contentPadding: const EdgeInsets.symmetric(
//                                     horizontal: 18,
//                                     vertical: 16,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       const SizedBox(height: 16),
//
//                       // Stats Banner
//                       if (filteredUsers.isNotEmpty)
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 20),
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                             decoration: BoxDecoration(
//                               color: const Color(0xFFECFDF5),
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             child: Row(
//                               children: [
//                                 const Icon(Icons.place_rounded,
//                                     size: 20, color: Color(0xFF10B981)),
//                                 const SizedBox(width: 12),
//                                 Text(
//                                   '${filteredUsers.length} Safe Zone${filteredUsers.length != 1 ? 's' : ''}',
//                                   style: const TextStyle(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w600,
//                                     color: Color(0xFF059669),
//                                   ),
//                                 ),
//                                 const Spacer(),
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                   child: const Text(
//                                     'Protected',
//                                     style: TextStyle(
//                                       fontSize: 10,
//                                       fontWeight: FontWeight.w600,
//                                       color: Color(0xFF10B981),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//
//                       const SizedBox(height: 12),
//
//                       // Safe Zones List
//                       Expanded(
//                         child: _isLoading
//                             ? const Center(
//                           child: CircularProgressIndicator(
//                             color: Color(0xFF10B981),
//                             strokeWidth: 3,
//                           ),
//                         )
//                             : filteredUsers.isEmpty
//                             ? Center(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.all(20),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFECFDF5),
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: const Icon(
//                                   Icons.location_off_rounded,
//                                   size: 48,
//                                   color: Color(0xFF10B981),
//                                 ),
//                               ),
//                               const SizedBox(height: 16),
//                               const Text(
//                                 'No safe zones found',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                   color: Color(0xFF64748B),
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               Text(
//                                 _searchController.text.isEmpty
//                                     ? 'Tap the + button to add a safe zone'
//                                     : 'Try a different search term',
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   color: Color(0xFF94A3B8),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         )
//                             : ListView.builder(
//                           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                           physics: const BouncingScrollPhysics(),
//                           itemCount: filteredUsers.length,
//                           itemBuilder: (context, index) {
//                             final user = filteredUsers[index];
//                             return _buildSafeZoneCard(user);
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ]),
//         floatingActionButton: FloatingActionButton(
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => const addzone(title: '')),
//             );
//           },
//           child: const Icon(Icons.add, size: 28),
//           backgroundColor: const Color(0xFF10B981),
//           elevation: 5,
//         ),
//       ),
//
//     );
//   }
//
//   Widget _buildSafeZoneCard(Map<String, dynamic> user) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(24),
//         border: Border.all(color: const Color(0xFFD1FAE5), width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFF10B981).withOpacity(0.05),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // Header with Place Name
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   const Color(0xFF10B981).withOpacity(0.1),
//                   const Color(0xFF059669).withOpacity(0.05),
//                 ],
//               ),
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(24),
//                 topRight: Radius.circular(24),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   width: 50,
//                   height: 50,
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                       colors: [Color(0xFF10B981), Color(0xFF059669)],
//                     ),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.location_on_rounded,
//                     size: 28,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         user['place_name'],
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1F2937),
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFD1FAE5),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: const Text(
//                           'Safe Zone',
//                           style: TextStyle(
//                             fontSize: 10,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF059669),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Coordinates Section
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 _buildCoordinateRow(
//                   Icons.gps_fixed,
//                   'Latitude',
//                   user['latitude'],
//                 ),
//                 const SizedBox(height: 12),
//                 _buildCoordinateRow(
//                   Icons.gps_fixed,
//                   'Longitude',
//                   user['longitude'],
//                 ),
//               ],
//             ),
//           ),
//
//           // Action Buttons
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               border: Border(
//                 top: BorderSide(color: const Color(0xFFD1FAE5), width: 1),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     onPressed: () async {
//                       SharedPreferences sh = await SharedPreferences.getInstance();
//                       sh.setString('zid', user['id'].toString());
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => const editzone(title: 'Edit Safe Zone')),
//                       );
//                     },
//                     icon: const Icon(Icons.edit_rounded, size: 18),
//                     label: const Text('Edit'),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF3B82F6),
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     onPressed: () => _deleteZone(user['id'].toString(), user['place_name']),
//                     icon: const Icon(Icons.delete_rounded, size: 18),
//                     label: const Text('Delete'),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFFEF4444),
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCoordinateRow(IconData icon, String label, String value) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: const Color(0xFFECFDF5),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(icon, size: 16, color: const Color(0xFF10B981)),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 11,
//                   color: Color(0xFF94A3B8),
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF1F2937),
//                   fontFamily: 'monospace',
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'dart:math' as math;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:womensafety/user/addzone.dart';
import 'package:womensafety/user/editzone.dart';
import 'newhome.dart';

void main() {
  runApp(const ViewHouseApp());
}

class ViewHouseApp extends StatelessWidget {
  const ViewHouseApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: user_viewzone(title: 'Safe Zones'),
    );
  }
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
    final p = Paint()..color = const Color(0xFF10B981).withOpacity(0.055);
    for (double x = 0; x < size.width; x += 28) {
      for (double y = 0; y < size.height; y += 28) {
        canvas.drawCircle(Offset(x, y), 1.4, p);
      }
    }
  }
  @override
  bool shouldRepaint(_) => false;
}

// ─── Search Bar ───────────────────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;
  final String hint;

  const _SearchBar({
    required this.controller,
    required this.onSearch,
    this.hint = "Search safe zones...",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.94),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFEDE9FE), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF10B981).withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: (value) => onSearch(),
        style: const TextStyle(fontSize: 15, color: Color(0xFF1F2937)),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF059669), fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          prefixIcon: const Padding(
            padding: EdgeInsets.all(12),
            child: Icon(Icons.search_rounded, size: 22, color: Color(0xFF10B981)),
          ),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.clear_rounded, size: 20, color: Color(0xFF10B981)),
            onPressed: () {
              controller.clear();
              onSearch();
            },
          )
              : null,
        ),
      ),
    );
  }
}

class user_viewzone extends StatefulWidget {
  const user_viewzone({super.key, required this.title});
  final String title;

  @override
  State<user_viewzone> createState() => _user_viewzoneState();
}

class _user_viewzoneState extends State<user_viewzone> with TickerProviderStateMixin {
  List<Map<String, dynamic>> users = [];
  List<Map<String, dynamic>> filteredUsers = [];
  TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;

  late AnimationController _waveCtrl, _petalCtrl, _entranceCtrl;
  late Animation<double> _entranceFade, _entranceScale;
  late Animation<Offset> _entranceSlide;

  final List<_Petal> _petals = [];
  final math.Random _rng = math.Random();

  @override
  void initState() {
    super.initState();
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
    viewUsers("");
  }

  void _spawnPetals() {
    final colors = [const Color(0xFF10B981), const Color(0xFF059669),
      const Color(0xFFC084FC), const Color(0xFFFBCFE8), const Color(0xFFE879F9)];
    for (int i = 0; i < 35; i++) {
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
    _searchController.dispose();
    super.dispose();
  }

  Future<void> viewUsers(String searchValue) async {
    setState(() => _isLoading = true);
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';
      String apiUrl = '$urls/viewsafezone_get/';

      var response = await http.post(Uri.parse(apiUrl), body: {
        'lid': lid
      });
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id': item['id'],
            'latitude': item['latitude'],
            'longitude': item['longitude'],
            'place_name': item['place_name'],
          });
        }
        setState(() {
          users = tempList;
          filteredUsers = tempList
              .where((user) =>
              user['place_name']
                  .toString()
                  .toLowerCase()
                  .contains(searchValue.toLowerCase()))
              .toList();
        });
      }
    } catch (e) {
      print("Error fetching users: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _searchZones(String query) {
    setState(() {
      filteredUsers = users
          .where((user) => user['place_name']
          .toString()
          .toLowerCase()
          .contains(query.toLowerCase()))
          .toList();
    });
  }

  Future<void> _deleteZone(String zid, String placeName) async {
    showDialog(
      context: context,
      builder: (context) =>
          AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text(
              'Delete Safe Zone',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
            ),
            content: Text(
              'Are you sure you want to delete "$placeName"?',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF6B7280),
              ),
            ),
            actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () async {


                  Navigator.pop(context);
                  setState(() => _isLoading = true);

                  SharedPreferences sh = await SharedPreferences.getInstance();
                  String? url = sh.getString('url');

                  if (url == null) {
                    Fluttertoast.showToast(msg: "Server URL not found.");
                    setState(() => _isLoading = false);
                    return;
                  }

                  final uri = Uri.parse('$url/delete_zone/');
                  var request = http.MultipartRequest('POST', uri);
                  request.fields['zid'] = zid;

                  try {
                    var response = await request.send();
                    var respStr = await response.stream.bytesToString();
                    var data = jsonDecode(respStr);

                    if (response.statusCode == 200 && data['status'] == 'ok') {
                      Fluttertoast.showToast(msg: "Safe zone deleted successfully.");
                      viewUsers(_searchController.text);
                    } else {
                      Fluttertoast.showToast(msg: "Deletion failed.");
                      setState(() => _isLoading = false);
                    }
                  } catch (e) {
                    Fluttertoast.showToast(msg: "Error: $e");
                    setState(() => _isLoading = false);
                  }
                  // Handle delete action
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEF4444),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Delete',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          )
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const user_newhome()),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFDF6FF),
        body: Stack(fit: StackFit.expand, children: [
          // Gradient base
          Container(decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFDF6FF), Color(0xFFFAF0FF), Color(0xFFF5E6FF)],
            ),
          )),

          // Animated waves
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
                  child: Column(
                    children: [
                      // App Bar
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        child: Row(
                          children: [
                            // Back button
                            GestureDetector(
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => const user_newhome()),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF10B981).withOpacity(0.1),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.arrow_back_ios_new,
                                    size: 18, color: Color(0xFF10B981)),
                              ),
                            ),
                            const SizedBox(width: 16),
                            // Title
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ShaderMask(
                                    shaderCallback: (b) => const LinearGradient(
                                      colors: [Color(0xFF10B981), Color(0xFF059669)],
                                    ).createShader(b),
                                    child: const Text(
                                      'Safe Zones',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                  ),
                                  const Text(
                                    "Your protected areas",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF059669),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Count badge
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [Color(0xFF10B981), Color(0xFF059669)],
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${filteredUsers.length}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Search Bar
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: _SearchBar(
                          controller: _searchController,
                          onSearch: () => _searchZones(_searchController.text),
                          hint: "Search safe zones...",
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Safe Zones List
                      Expanded(
                        child: _isLoading
                            ? const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF10B981),
                            strokeWidth: 3,
                          ),
                        )
                            : filteredUsers.isEmpty
                            ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [Color(0xFF10B981), Color(0xFF059669)],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF10B981).withOpacity(0.3),
                                      blurRadius: 20,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.location_off_rounded,
                                  size: 48,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 24),
                              const Text(
                                'No Safe Zones Found',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _searchController.text.isEmpty
                                    ? 'Tap the + button to add a safe zone'
                                    : 'Try a different search term',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF059669),
                                ),
                              ),
                            ],
                          ),
                        )
                            : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          physics: const BouncingScrollPhysics(),
                          itemCount: filteredUsers.length,
                          itemBuilder: (context, index) {
                            final user = filteredUsers[index];
                            return _buildSafeZoneCard(user);
                          },
                        ),
                      ),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ]),
        floatingActionButton: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF10B981), Color(0xFF059669)],
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF10B981).withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const addzone(title: '')),
              );
            },
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
          ),
        ),
      ),
    );
  }

  Widget _buildSafeZoneCard(Map<String, dynamic> user) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEDE9FE), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF10B981).withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with Place Name
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFFFDF6FF),
                  const Color(0xFFFAF0FF),
                ],
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF10B981), Color(0xFF059669)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF10B981).withOpacity(0.3),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.location_on_rounded,
                    size: 28,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user['place_name'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Safe Zone',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF10B981),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Coordinates Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildCoordinateRow(
                  Icons.gps_fixed,
                  'Latitude',
                  user['latitude'],
                ),
                const SizedBox(height: 12),
                _buildCoordinateRow(
                  Icons.gps_fixed,
                  'Longitude',
                  user['longitude'],
                ),
              ],
            ),
          ),

          // Action Buttons
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: const Color(0xFFEDE9FE), width: 1),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      SharedPreferences sh = await SharedPreferences.getInstance();
                      sh.setString('zid', user['id'].toString());
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const editzone(title: 'Edit Safe Zone')),
                      );
                    },
                    icon: const Icon(Icons.edit_rounded, size: 18),
                    label: const Text(''),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF059669),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _deleteZone(user['id'].toString(), user['place_name']),
                    icon: const Icon(Icons.delete_rounded, size: 18),
                    label: const Text(''),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEF4444),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom decoration
          Container(
            height: 4,
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xFF10B981), Color(0xFF059669)],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoordinateRow(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5FF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 16, color: const Color(0xFF10B981)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF64748B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}