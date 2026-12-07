// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:url_launcher/url_launcher.dart';
// import 'package:womensafety/user/add_complaint.dart';
// import 'package:womensafety/womensafetyofficer/editrule.dart';
//
// import 'newhome.dart';
//
// void main() {
//   runApp(const view_reply());
// }
//
// class view_reply extends StatelessWidget {
//   const view_reply({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: userview_reply(title: 'View Users'),
//     );
//   }
// }
//
// class userview_reply extends StatefulWidget {
//   const userview_reply({super.key, required this.title});
//   final String title;
//
//   @override
//   State<userview_reply> createState() => _userview_replyState();
// }
//
// class _userview_replyState extends State<userview_reply> {
//   List<Map<String, dynamic>> users = [];
//   List<Map<String, dynamic>> filteredUsers = [];
//   List<String> nameSuggestions = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewUsers("");
//   }
//
//   Future<void> viewUsers(String searchValue) async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String img = sh.getString('img_url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//       String apiUrl = '$urls/userview_replay/';
//
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'lid':lid
//       });
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'],
//             'date': item['date'],
//             'complaint': item['complaint'],
//             'status': item['status'],
//             'reply': item['reply'],
//           });
//         }
//         setState(() {
//           users = tempList;
//           filteredUsers = tempList
//               .where((user) =>
//               user['complaint']
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchValue.toLowerCase()))
//               .toList();
//           nameSuggestions = users.map((e) => e['complaint'].toString()).toSet().toList();
//         });
//       }
//     } catch (e) {
//       print("Error fetching users: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//         onWillPop: () async {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => const user_newhome()),
//           );
//           return false; // Prevent default pop
//         },
//         child:Scaffold(
//           appBar: AppBar(
//             backgroundColor: Color.fromARGB(255, 232, 177, 61),
//             title: Text('Search by name'),
//             // suggestions: nameSuggestions,
//             // onSearch: (value) {
//             //   setState(() {
//             //     filteredUsers = users
//             //         .where((user) => user['name']
//             //         .toString()
//             //         .toLowerCase()
//             //         .contains(value.toLowerCase()))
//             //         .toList();
//             //   });
//             // },
//           ),
//           body: ListView.builder(
//             shrinkWrap: true,
//             physics: BouncingScrollPhysics(),
//             itemCount: filteredUsers.length,
//             itemBuilder: (context, index) {
//               final user = filteredUsers[index];
//               return Card(
//                 margin: const EdgeInsets.all(10),
//                 elevation: 5,
//                 child: ListTile(
//                   // leading: CircleAvatar(
//                   //   backgroundImage: NetworkImage(user['photo']),
//                   //   radius: 30,
//                   // ),
//                   title: Text(user['date'], style: TextStyle(fontWeight: FontWeight.bold)),
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text("complaint: ${user['complaint']}"),
//                       Text("status: ${user['status']}"),
//                       Text("reply: ${user['reply']}"),
//
//
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//           floatingActionButton: FloatingActionButton(onPressed: (){
//
//
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>add_complaint(title: '')));
//           },child: Icon(Icons.add),),
//         ));
//   }
// }
//


import 'dart:math' as math;
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:womensafety/user/add_complaint.dart';
import 'package:womensafety/womensafetyofficer/editrule.dart';
import 'newhome.dart';

void main() {
  runApp(const view_reply());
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
    final p = Paint()..color = const Color(0xFF3B82F6).withOpacity(0.055);
    for (double x = 0; x < size.width; x += 28) {
      for (double y = 0; y < size.height; y += 28) {
        canvas.drawCircle(Offset(x, y), 1.4, p);
      }
    }
  }
  @override
  bool shouldRepaint(_) => false;
}

// ─── Soft Card ────────────────────────────────────────────────────────────────
class _SoftCard extends StatelessWidget {
  final Widget child;
  const _SoftCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.94),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFEDE9FE), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B82F6).withOpacity(0.08),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ─── Search Bar ───────────────────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;
  final String hint;

  const _SearchBar({
    required this.controller,
    required this.onSearch,
    this.hint = "Search by complaint...",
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
            color: const Color(0xFF3B82F6).withOpacity(0.08),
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
          hintStyle: const TextStyle(color: Color(0xFF1F2937), fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          prefixIcon: const Padding(
            padding: EdgeInsets.all(12),
            child: Icon(Icons.search_rounded, size: 22, color: Color(0xFF1F2937)),
          ),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.clear_rounded, size: 20, color: Color(0xFF1F2937)),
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

// ─── Complaint Card ───────────────────────────────────────────────────────────
class _ComplaintCard extends StatelessWidget {
  final Map<String, dynamic> complaint;
  final int index;

  const _ComplaintCard({
    required this.complaint,
    required this.index,
  });

  Color _getStatusColor(String status) {
    switch(status.toLowerCase()) {
      case 'pending':
        return const Color(0xFFF59E0B);
      case 'resolved':
        return const Color(0xFF22C55E);
      case 'in progress':
        return const Color(0xFF3B82F6);
      default:
        return const Color(0xFF64748B);
    }
  }

  IconData _getStatusIcon(String status) {
    switch(status.toLowerCase()) {
      case 'pending':
        return Icons.pending_actions_rounded;
      case 'resolved':
        return Icons.check_circle_rounded;
      case 'in progress':
        return Icons.hourglass_top_rounded;
      default:
        return Icons.info_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasReply = complaint['reply'] != null && complaint['reply'].toString().isNotEmpty;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEDE9FE), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B82F6).withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with date and status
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
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF3B82F6).withOpacity(0.3),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.chat_bubble_outline_rounded, size: 20, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Complaint #${complaint['id']}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        complaint['date'],
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF3B82F6),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(complaint['status']).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getStatusIcon(complaint['status']),
                        size: 14,
                        color: _getStatusColor(complaint['status']),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        complaint['status'],
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: _getStatusColor(complaint['status']),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Complaint content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your Complaint',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3B82F6),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAF5FF),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    complaint['complaint'],
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF374151),
                      height: 1.4,
                    ),
                  ),
                ),

                // Reply section (if exists)
                if (hasReply) ...[
                  const SizedBox(height: 16),
                  const Divider(color: Color(0xFFEDE9FE)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: const Color(0xFF3B82F6).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.reply_rounded, size: 16, color: Color(0xFF3B82F6)),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Official Reply',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF3B82F6),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDF2F8),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFFCE7F3), width: 1),
                    ),
                    child: Text(
                      complaint['reply'],
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF1F2937),
                        height: 1.4,
                      ),
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7).withOpacity(0.4),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.access_time_rounded, size: 14, color: Color(0xFFF59E0B)),
                        SizedBox(width: 6),
                        Text(
                          'Awaiting response from authority',
                          style: TextStyle(fontSize: 12, color: Color(0xFFB45309)),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class view_reply extends StatelessWidget {
  const view_reply({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: userview_reply(title: 'My Complaints'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class userview_reply extends StatefulWidget {
  const userview_reply({super.key, required this.title});
  final String title;

  @override
  State<userview_reply> createState() => _userview_replyState();
}

class _userview_replyState extends State<userview_reply> with TickerProviderStateMixin {
  List<Map<String, dynamic>> users = [];
  List<Map<String, dynamic>> filteredUsers = [];
  final TextEditingController _searchController = TextEditingController();

  late AnimationController _waveCtrl, _petalCtrl, _entranceCtrl;
  late Animation<double> _entranceFade, _entranceScale;
  late Animation<Offset> _entranceSlide;

  final List<_Petal> _petals = [];
  final math.Random _rng = math.Random();

  @override
  void initState() {
    super.initState();
    _waveCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 5))..repeat();
    _petalCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat();
    _entranceCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));

    _entranceFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _entranceCtrl, curve: const Interval(0, 0.65, curve: Curves.easeOut)));
    _entranceSlide = Tween<Offset>(begin: const Offset(0, 0.35), end: Offset.zero)
        .animate(CurvedAnimation(parent: _entranceCtrl, curve: const Interval(0.1, 0.9, curve: Curves.easeOutCubic)));
    _entranceScale = Tween<double>(begin: 0.85, end: 1.0).animate(
        CurvedAnimation(parent: _entranceCtrl, curve: const Interval(0.1, 0.85, curve: Curves.easeOutBack)));

    _spawnPetals();
    _petalCtrl.addListener(_floatPetals);
    _entranceCtrl.forward();
    viewUsers("");
  }

  void _spawnPetals() {
    final colors = [const Color(0xFFF0ABFC), const Color(0xFFFDA4AF),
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
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';
      String apiUrl = '$urls/userview_replay/';

      var response = await http.post(Uri.parse(apiUrl), body: {
        'lid': lid
      });
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id': item['id'],
            'date': item['date'],
            'complaint': item['complaint'],
            'status': item['status'],
            'reply': item['reply'] ?? 'No reply yet',
          });
        }
        setState(() {
          users = tempList;
          _filterUsers(searchValue);
        });
      }
    } catch (e) {
      print("Error fetching complaints: $e");
    }
  }

  void _filterUsers(String searchValue) {
    setState(() {
      filteredUsers = users
          .where((user) =>
          user['complaint']
              .toString()
              .toLowerCase()
              .contains(searchValue.toLowerCase()))
          .toList();
    });
  }

  void _onSearch() {
    _filterUsers(_searchController.text);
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
              painter: PetalPainter(petals: _petals, tick: _petalCtrl.value * 2 * math.pi),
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
                                      color: const Color(0xFF3B82F6).withOpacity(0.1),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.arrow_back_ios_new,
                                    size: 18, color: Color(0xFF3B82F6)),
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
                                      colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
                                    ).createShader(b),
                                    child: const Text(
                                      'My Complaints',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                  ),
                                  const Text(
                                    "Track your complaint status",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF3B82F6),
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
                                  colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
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
                          onSearch: _onSearch,
                          hint: "Search complaints...",
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Complaints List
                      Expanded(
                        child: filteredUsers.isEmpty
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
                                    colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF3B82F6).withOpacity(0.3),
                                      blurRadius: 20,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.chat_bubble_outline_rounded,
                                  size: 48,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 24),
                              const Text(
                                'No Complaints Found',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Tap the + button to file a complaint',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF3B82F6),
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
                            return _ComplaintCard(
                              complaint: filteredUsers[index],
                              index: index,
                            );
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
              colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3B82F6).withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: FloatingActionButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => add_complaint(title: '')));
            },
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
          ),
        ),
      ),
    );
  }
}