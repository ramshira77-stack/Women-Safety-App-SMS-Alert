// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:url_launcher/url_launcher.dart';
// import 'package:womensafety/womensafetyofficer/editmotivation.dart';
//
// import 'newhome.dart';
//
// void main() {
//   runApp(const viewmotivation());
// }
//
// class viewmotivation extends StatelessWidget {
//   const viewmotivation({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: userviewsendreport(title: 'View Users'),
//     );
//   }
// }
//
// class userviewsendreport extends StatefulWidget {
//   const userviewsendreport({super.key, required this.title});
//   final String title;
//
//   @override
//   State<userviewsendreport> createState() => _userviewsendreportState();
// }
//
// class _userviewsendreportState extends State<userviewsendreport> {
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
//       String apiUrl = '$urls/userviewreport/';
//
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'lid':lid
//
//       });
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'],
//             'report': item['report'],
//             'latitude': item['latitude'],
//             'longitude': item['longitude'],
//             'longitude': item['longitude'],
//             'reply': item['reply'],
//             'status': item['status'],
//             'time': item['time'].toString(),
//             'date': item['date'].toString(),
//             'police': item['police'].toString(),
//             'file': img + item['file'].toString(),
//           });
//         }
//         setState(() {
//           users = tempList;
//           filteredUsers = tempList
//               .where((user) =>
//               user['report']
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchValue.toLowerCase()))
//               .toList();
//           nameSuggestions = users.map((e) => e['report'].toString()).toSet().toList();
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
//                       Text("time: ${user['time']}"),
//                       Text("police: ${user['police']}"),
//                       Text("latitude: ${user['latitude']}"),
//                       Text("longitude: ${user['longitude']}"),
//                       Text("report: ${user['report']}"),
//                       Text("reply: ${user['reply']}"),
//                       Text("status: ${user['status']}"),
//                       ElevatedButton(child: Text("Watch Video",style:TextStyle(color:Colors.deepPurple)),
//                           onPressed: () async {
//                             final Uri _url = Uri.parse(user['file']);
//                             if (!await launchUrl(_url,
//                                 mode: LaunchMode.externalApplication)) {
//                               throw Exception('Could not launch $_url');
//                             }
//                           }),
//
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ));
//   }
// }


import 'dart:math' as math;
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:womensafety/womensafetyofficer/editmotivation.dart';
import 'newhome.dart';

void main() {
  runApp(const viewmotivation());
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

// ─── Search Bar ───────────────────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;
  final String hint;

  const _SearchBar({
    required this.controller,
    required this.onSearch,
    this.hint = "Search reports...",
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
            color: const Color(0xFFD946EF).withOpacity(0.08),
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

// ─── Report Card ──────────────────────────────────────────────────────────────
class _ReportCard extends StatelessWidget {
  final Map<String, dynamic> report;
  final int index;

  const _ReportCard({
    required this.report,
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
      case 'rejected':
        return const Color(0xFFEF4444);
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
      case 'rejected':
        return Icons.cancel_rounded;
      default:
        return Icons.info_rounded;
    }
  }

  Future<void> _launchFile(String fileUrl) async {
    final Uri url = Uri.parse(fileUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> _launchLocation(double lat, double lng) async {
    final Uri url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch map');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasReply = report['reply'] != null && report['reply'].toString().isNotEmpty;
    final bool hasFile = report['file'] != null && report['file'].toString().isNotEmpty;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEDE9FE), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF14B8A6).withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with date, time and status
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
                      colors: [Color(0xFF0D9488), Color(0xFF14B8A6)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF14B8A6).withOpacity(0.3),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.report_rounded,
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
                        'Report #${report['id']}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF14B8A6),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Column(
                        children: [

                          Row(
                            children: [
                              const Icon(Icons.calendar_today_rounded, size: 12, color: Color(0xFF14B8A6)),
                              const SizedBox(width: 4),
                              Text(
                                report['date'],
                                style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                              ),
                            ],
                          ),

                          Row(
                            children: [

                              const SizedBox(width: 12),
                              const Icon(Icons.access_time_rounded, size: 12, color: Color(0xFF14B8A6)),
                              const SizedBox(width: 4),
                              Text(
                                report['time'],
                                style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                              ),

                            ],
                          ),




                        ],
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [ Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getStatusColor(report['status']).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getStatusIcon(report['status']),
                          size: 14,
                          color: _getStatusColor(report['status']),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          report['status'],
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: _getStatusColor(report['status']),
                          ),
                        ),
                      ],
                    ),
                  ),
    ]
                ),
              ],
            ),
          ),

          // Report content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Police Station
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAF5FF),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.local_police_rounded, size: 18, color: Color(0xFF14B8A6)),
                      const SizedBox(width: 12),
                      const Text(
                        'Police Station:',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          report['police'],
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Location section
                GestureDetector(
                  onTap: () => _launchLocation(
                    double.parse(report['latitude'].toString()),
                    double.parse(report['longitude'].toString()),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF5FF),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on_rounded, size: 18, color: Color(0xFF14B8A6)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Location Coordinates',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${report['latitude']}, ${report['longitude']}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF14B8A6).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'View Map',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF14B8A6),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Report description
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAF5FF),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.description_rounded, size: 16, color: Color(0xFF14B8A6)),
                          SizedBox(width: 8),
                          Text(
                            'Report Description',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF14B8A6),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        report['report'],
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF374151),
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                // Attachment section
                if (hasFile) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF5FF),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.attach_file_rounded, size: 18, color: Color(0xFF14B8A6)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Attachment',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                report['file'].split('/').last,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF1F2937),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () => _launchFile(report['file']),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF14B8A6),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.visibility_rounded, size: 16, color: Colors.white),
                              SizedBox(width: 6),
                              Text(
                                'View',
                                style: TextStyle(fontSize: 12, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                // Reply section (if exists)
                if (hasReply) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDF2F8),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFFCE7F3), width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.reply_rounded, size: 16, color: Color(0xFF14B8A6)),
                            SizedBox(width: 8),
                            Text(
                              'Official Reply',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF14B8A6),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          report['reply'],
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF1F2937),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Bottom decoration
          Container(
            height: 4,
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  _getStatusColor(report['status']),
                  _getStatusColor(report['status']).withOpacity(0.3),
                ],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Shimmer Loading Card ─────────────────────────────────────────────────────
class _ShimmerLoadingCard extends StatelessWidget {
  const _ShimmerLoadingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEDE9FE), width: 1),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFE9D5FF),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 14,
                      width: 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9D5FF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 16,
                      width: 150,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9D5FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 70,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFE9D5FF),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 60,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE9D5FF),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            height: 80,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE9D5FF),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            height: 4,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE9D5FF),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

class viewmotivation extends StatelessWidget {
  const viewmotivation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: userviewsendreport(title: 'My Reportssss'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class userviewsendreport extends StatefulWidget {
  const userviewsendreport({super.key, required this.title});
  final String title;

  @override
  State<userviewsendreport> createState() => _userviewsendreportState();
}

class _userviewsendreportState extends State<userviewsendreport> with TickerProviderStateMixin {
  List<Map<String, dynamic>> users = [];
  List<Map<String, dynamic>> filteredUsers = [];
  final TextEditingController _searchController = TextEditingController();
  bool isLoading = true;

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
      String img = sh.getString('img_url') ?? '';
      String lid = sh.getString('lid') ?? '';
      String apiUrl = '$urls/userviewreport/';

      var response = await http.post(Uri.parse(apiUrl), body: {
        'lid': lid
      });
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id': item['id'],
            'report': item['report'],
            'latitude': item['latitude'],
            'longitude': item['longitude'],
            'reply': item['reply'] ?? 'No reply yet',
            'status': item['status'],
            'time': item['time'].toString(),
            'date': item['date'].toString(),
            'police': item['police'].toString(),
            'file': img + item['file'].toString(),
          });
        }
        setState(() {
          users = tempList;
          _filterUsers(searchValue);
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      print("Error fetching reports: $e");
      setState(() => isLoading = false);
    }
  }

  void _filterUsers(String searchValue) {
    setState(() {
      filteredUsers = users
          .where((user) =>
          user['report']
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
                                      color: const Color(0xFF14B8A6).withOpacity(0.1),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.arrow_back_ios_new,
                                    size: 18, color: Color(0xFF14B8A6)),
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
                                      colors: [Color(0xFF0D9488), Color(0xFF14B8A6)],
                                    ).createShader(b),
                                    child: const Text(
                                      'My Reports',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                  ),
                                  const Text(
                                    "Track your emergency reports",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF14B8A6),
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
                                  colors: [Color(0xFF0D9488), Color(0xFF14B8A6)],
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
                          hint: "Search reports...",
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Reports List
                      Expanded(
                        child: isLoading
                            ? ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          itemCount: 3,
                          itemBuilder: (context, index) => const _ShimmerLoadingCard(),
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
                                    colors: [Color(0xFF0D9488), Color(0xFF14B8A6)],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF14B8A6).withOpacity(0.3),
                                      blurRadius: 20,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.report_rounded,
                                  size: 48,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 24),
                              const Text(
                                'No Reports Found',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'You haven\'t filed any reports yet',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF14B8A6),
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
                            return _ReportCard(
                              report: filteredUsers[index],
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
      ),
    );
  }
}
