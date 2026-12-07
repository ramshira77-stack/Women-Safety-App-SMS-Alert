// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:womensafety/user/sendreport.dart';
// import 'newhome.dart';
// import 'package:location/location.dart';
// void main() {
//   runApp(const ViewPoliceApp());
// }
//
// class ViewPoliceApp extends StatelessWidget {
//   const ViewPoliceApp({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: user_policestation(title: 'Nearby Police Stations'),
//     );
//   }
// }
//
// class user_policestation extends StatefulWidget {
//   const user_policestation({super.key, required this.title});
//   final String title;
//
//   @override
//   State<user_policestation> createState() => _user_policestationState();
// }
//
// class _user_policestationState extends State<user_policestation> {
//   List<Map<String, dynamic>> users = [];
//   bool isLoading = true;
//
//
//
//   @override
//   void initState() {
//     super.initState();
//     init();
//   }
//
//   Future<void> init() async {
//     await saveLocation();   // 🔥 FIRST get location
//     await viewUsers();      // 🔥 THEN call API
//   }
//
//
//   Future<void> saveLocation() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     Location location = Location();
//
//     bool serviceEnabled;
//     PermissionStatus permissionGranted;
//
//     // ✅ Check if GPS is ON
//     serviceEnabled = await location.serviceEnabled();
//     if (!serviceEnabled) {
//       serviceEnabled = await location.requestService();
//       if (!serviceEnabled) {
//         print("Location service not enabled");
//         return;
//       }
//     }
//
//     // ✅ Check permission
//     permissionGranted = await location.hasPermission();
//     if (permissionGranted == PermissionStatus.denied) {
//       permissionGranted = await location.requestPermission();
//       if (permissionGranted != PermissionStatus.granted) {
//         print("Location permission denied");
//         return;
//       }
//     }
//
//     // ✅ Get location
//     LocationData locationData = await location.getLocation();
//
//     double? lat = locationData.latitude;
//     double? long = locationData.longitude;
//
//     print("REAL LAT: $lat");
//     print("REAL LONG: $long");
//
//     if (lat != null && long != null) {
//       // ✅ SAVE to SharedPreferences
//       sh.setString('lat', lat.toString());
//       sh.setString('long', long.toString());
//     }
//   }
//
//
//
//   Future<void> viewUsers() async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//
//       String urls = sh.getString('url') ?? '';
//       String img = sh.getString('img_url') ?? '';
//
//       // ✅ Get stored latitude & longitude
//       String lat = sh.getString('lat') ?? '';
//       String long = sh.getString('long') ?? '';
//
//       print("Stored Lat: $lat , Long: $long");
//
//       String apiUrl = '$urls/userviewpolicestation_get/';
//
//       var response = await http.post(
//         Uri.parse(apiUrl),
//         body: {
//           'lat': lat,
//           'long': long,
//         },
//       );
//
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'],
//             'station_name': item['station_name'],
//             'email': item['email'],
//             'phone': item['phone'],
//             'place': item['place'],
//             'post': item['post'],
//             'district': item['district'],
//             'state': item['state'],
//             'pin': item['pin'],
//             'latitude': item['lat'],
//             'longitude': item['long'],
//             'distance': item['dis'],
//             'image': img + item['image'],
//           });
//         }
//
//         setState(() {
//           users = tempList;
//           isLoading = false;
//         });
//       } else {
//         setState(() => isLoading = false);
//       }
//     } catch (e) {
//       print("Error: $e");
//       setState(() => isLoading = false);
//     }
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
//         appBar: AppBar(
//           backgroundColor: const Color.fromARGB(255, 232, 177, 61),
//           title: const Text('Nearby Police Stations'),
//         ),
//         body: isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : users.isEmpty
//             ? const Center(child: Text("No nearby police stations found"))
//             : ListView.builder(
//           itemCount: users.length,
//           itemBuilder: (context, index) {
//             final user = users[index];
//
//             return Card(
//               margin: const EdgeInsets.all(10),
//               elevation: 5,
//               child: ListTile(
//                 leading: CircleAvatar(
//                   backgroundImage: NetworkImage(user['image']),
//                   radius: 30,
//                 ),
//                 title: Text(
//                   user['station_name'],
//                   style: const TextStyle(
//                       fontWeight: FontWeight.bold),
//                 ),
//                 subtitle: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Email: ${user['email']}"),
//                     Text("Phone: ${user['phone']}"),
//                     Text("Place: ${user['place']}"),
//                     Text("Post: ${user['post']}"),
//                     Text("District: ${user['district']}"),
//                     Text("State: ${user['state']}"),
//                     Text("PIN: ${user['pin']}"),
//                     Text(
//                       "Distance: ${user['distance']} km",
//                       style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Colors.red),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     ElevatedButton(
//                       onPressed: () async {
//                         SharedPreferences sh =
//                         await SharedPreferences.getInstance();
//                         sh.setString(
//                             'pid', user['id'].toString());
//
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                             const usersendreport(title: ''),
//                           ),
//                         );
//                       },
//                       child: const Text('Send Report'),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }


import 'dart:math' as math;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:womensafety/user/sendreport.dart';
import 'newhome.dart';
import 'package:location/location.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';


void main() {
  runApp(const ViewPoliceApp());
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
    final p = Paint()..color = const Color(0xff837717).withOpacity(0.055);
    for (double x = 0; x < size.width; x += 28) {
      for (double y = 0; y < size.height; y += 28) {
        canvas.drawCircle(Offset(x, y), 1.4, p);
      }
    }
  }
  @override
  bool shouldRepaint(_) => false;
}

// ─── Police Station Card ─────────────────────────────────────────────────────
class _PoliceStationCard extends StatelessWidget {
  final Map<String, dynamic> station;
  final int index;
  final VoidCallback onSendReport;

  const _PoliceStationCard({
    required this.station,
    required this.index,
    required this.onSendReport,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEDE9FE), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff837717).withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with police icon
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
                // Police badge
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFAFB42B), Color(0xff837717)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xff837717).withOpacity(0.3),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: station['image'].toString().isNotEmpty
                        ? Image.network(
                      station['image'],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.local_police_rounded,
                          size: 32,
                          color: Colors.white,
                        );
                      },
                    )
                        : const Icon(
                      Icons.local_police_rounded,
                      size: 32,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        station['station_name'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xff837717).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.location_on_rounded,
                                  size: 12,
                                  color: Color(0xff837717),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${station['distance']} km away',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff837717),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Station details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Contact section
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAF5FF),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      _DetailRow(
                        icon: Icons.email_outlined,
                        label: 'Email',
                        value: station['email'],
                        iconColor: const Color(0xff837717),
                      ),
                      const SizedBox(height: 8),
                      _DetailRow(
                        icon: Icons.phone_outlined,
                        label: 'Phone',
                        value: station['phone'],
                        iconColor: const Color(0xff837717),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Address section
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAF5FF),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      _DetailRow(
                        icon: Icons.location_city_outlined,
                        label: 'Place',
                        value: station['place'],
                        iconColor: const Color(0xff837717),
                      ),
                      const SizedBox(height: 8),
                      _DetailRow(
                        icon: Icons.local_post_office_outlined,
                        label: 'Post',
                        value: station['post'],
                        iconColor: const Color(0xff837717),
                      ),
                      const SizedBox(height: 8),
                      _DetailRow(
                        icon: Icons.map_outlined,
                        label: 'District',
                        value: station['district'],
                        iconColor: const Color(0xff837717),
                      ),
                      const SizedBox(height: 8),
                      _DetailRow(
                        icon: Icons.flag_outlined,
                        label: 'State',
                        value: station['state'],
                        iconColor: const Color(0xff837717),
                      ),
                      const SizedBox(height: 8),
                      _DetailRow(
                        icon: Icons.pin_drop_outlined,
                        label: 'PIN Code',
                        value: station['pin'],
                        iconColor: const Color(0xff837717),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Send Report Button
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFAFB42B), Color(0xff837717)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xff837717).withOpacity(0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: onSendReport,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.report_rounded,
                          size: 20,
                          color: Colors.white,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Send Emergency Report',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                ),
                // ElevatedButton(
                //   child: const Text("call now"),
                //   onPressed: () async {
                //     FlutterPhoneDirectCaller.callNumber(station['phone']);
                //   },
                // ),
            SizedBox(height: 40,),
                Material(
                  shape: CircleBorder(), // Makes the button circular
                  color: Colors.black45, // Background color
                  child: IconButton(
                    icon: const Icon(Icons.call),
                    color: Colors.white, // Icon color
                    onPressed: () async {
                      FlutterPhoneDirectCaller.callNumber(station['phone']);
                    },
                    tooltip: 'Call Now',
                    padding: EdgeInsets.all(12),
                    iconSize: 30,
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

// ─── Detail Row Widget ────────────────────────────────────────────────────────
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: iconColor),
        const SizedBox(width: 12),
        SizedBox(
          width: 60,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF1F2937),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

// ─── Loading Shimmer Effect ───────────────────────────────────────────────────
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
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFFE9D5FF),
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 20,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9D5FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 14,
                      width: 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9D5FF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 80,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE9D5FF),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 50,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE9D5FF),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ],
      ),
    );
  }
}

class ViewPoliceApp extends StatelessWidget {
  const ViewPoliceApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: user_policestation(title: 'Nearby Police Stations'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class user_policestation extends StatefulWidget {
  const user_policestation({super.key, required this.title});
  final String title;

  @override
  State<user_policestation> createState() => _user_policestationState();
}

class _user_policestationState extends State<user_policestation> with TickerProviderStateMixin {
  List<Map<String, dynamic>> users = [];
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
    init();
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
    super.dispose();
  }

  Future<void> init() async {
    await saveLocation();
    await viewUsers();
  }

  Future<void> saveLocation() async {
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
  }

  Future<void> viewUsers() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();

      String urls = sh.getString('url') ?? '';
      String img = sh.getString('img_url') ?? '';

      String lat = sh.getString('lat') ?? '';
      String long = sh.getString('long') ?? '';

      String apiUrl = '$urls/userviewpolicestation_get/';

      var response = await http.post(
        Uri.parse(apiUrl),
        body: {
          'lat': lat,
          'long': long,
        },
      );

      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];

        for (var item in jsonData['data']) {
          tempList.add({
            'id': item['id'],
            'station_name': item['station_name'],
            'email': item['email'],
            'phone': item['phone'],
            'place': item['place'],
            'post': item['post'],
            'district': item['district'],
            'state': item['state'],
            'pin': item['pin'],
            'latitude': item['lat'],
            'longitude': item['long'],
            'distance': item['dis'],
            'image': img + item['image'],
          });
        }

        setState(() {
          users = tempList;
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      print("Error: $e");
      setState(() => isLoading = false);
    }
  }

  void _sendReport(String stationId) async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    sh.setString('pid', stationId);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const usersendreport(title: ''),
      ),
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
                                      color: const Color(0xff837717).withOpacity(0.1),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.arrow_back_ios_new,
                                    size: 18, color: Color(0xff837717)),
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
                                      colors: [Color(0xFFAFB42B), Color(0xff837717)],
                                    ).createShader(b),
                                    child: const Text(
                                      'Police Stations',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                  ),
                                  const Text(
                                    "Nearest stations near you",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xff837717),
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
                                  colors: [Color(0xFFAFB42B), Color(0xff837717)],
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${users.length}',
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

                      const SizedBox(height: 8),

                      // Stations List
                      Expanded(
                        child: isLoading
                            ? ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          itemCount: 3,
                          itemBuilder: (context, index) => const _ShimmerLoadingCard(),
                        )
                            : users.isEmpty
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
                                    colors: [Color(0xFFAFB42B), Color(0xff837717)],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xff837717).withOpacity(0.3),
                                      blurRadius: 20,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.local_police_rounded,
                                  size: 48,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 24),
                              const Text(
                                'No Police Stations Found',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'No nearby police stations available',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xff837717),
                                ),
                              ),
                            ],
                          ),
                        )
                            : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          physics: const BouncingScrollPhysics(),
                          itemCount: users.length,
                          itemBuilder: (context, index) {
                            return _PoliceStationCard(
                              station: users[index],
                              index: index,
                              onSendReport: () => _sendReport(users[index]['id'].toString()),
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