// //
// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:womensafety/user/newhome.dart';
// // import 'package:womensafety/user/signupp.dart';
// // import 'package:womensafety/womensafetyofficer/newhome.dart';
// //
// // import 'forgot_password.dart';
// // import 'main.dart';
// //
// //
// // void main() {
// //   runApp(const MaterialApp(
// //     debugShowCheckedModeBanner: false,
// //     home: login(title: 'Login'),
// //   ));
// // }
// //
// // class login extends StatefulWidget {
// //   const login({super.key, required this.title});
// //   final String title;
// //
// //   @override
// //   State<login> createState() => _loginState();
// // }
// //
// // class _loginState extends State<login> {
// //   final TextEditingController _usernametextController = TextEditingController();
// //   final TextEditingController _passwordtextController = TextEditingController();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return WillPopScope(
// //         onWillPop: () async {
// //       Navigator.pushReplacement(
// //         context,
// //         MaterialPageRoute(builder: (context) => const MyHomePage(title: '',)),
// //       );
// //       return false; // Prevent default pop
// //     },
// //     child:Scaffold(
// //       backgroundColor: const Color(0xFFEFF3FF), // Light blue background
// //       body: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             // Top Shape and Logo
// //             Stack(
// //               children: [
// //                 Container(
// //                   height: 180,
// //                   decoration: const BoxDecoration(
// //                     color: Color(0xFF0047AB),
// //                     borderRadius:
// //                     BorderRadius.only(bottomLeft: Radius.circular(80)),
// //                   ),
// //                 ),
// //                 const Positioned(
// //                   top: 100,
// //                   left: 20,
// //                   child: Text(
// //                     'Smart Billing',
// //                     style: TextStyle(
// //                         fontSize: 32,
// //                         color: Colors.white,
// //                         fontWeight: FontWeight.bold),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //
// //             const SizedBox(height: 40),
// //
// //             Padding(
// //               padding: const EdgeInsets.symmetric(horizontal: 24.0),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   const Text("Email id",
// //                       style:
// //                       TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
// //                   const SizedBox(height: 10),
// //                   TextField(
// //                     controller: _usernametextController,
// //                     decoration: InputDecoration(
// //                       hintText: "Enter your email",
// //                       filled: true,
// //                       fillColor: Colors.white,
// //                       border: OutlineInputBorder(
// //                           borderRadius: BorderRadius.circular(8),
// //                           borderSide: BorderSide.none),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 20),
// //                   const Text("Password",
// //                       style:
// //                       TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
// //                   const SizedBox(height: 10),
// //                   TextField(
// //                     controller: _passwordtextController,
// //                     obscureText: true,
// //                     decoration: InputDecoration(
// //                       hintText: "••••••••",
// //                       filled: true,
// //                       fillColor: Colors.white,
// //                       border: OutlineInputBorder(
// //                           borderRadius: BorderRadius.circular(8),
// //                           borderSide: BorderSide.none),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 30),
// //
// //                   // Login Button
// //                   SizedBox(
// //                     width: double.infinity,
// //                     child: ElevatedButton(
// //                       onPressed: _send_data,
// //                       style: ElevatedButton.styleFrom(
// //                         padding: const EdgeInsets.symmetric(vertical: 16),
// //                         backgroundColor: Colors.orange,
// //                         shape: RoundedRectangleBorder(
// //                             borderRadius: BorderRadius.circular(12)),
// //                       ),
// //                       child: const Text("Login",
// //                           style: TextStyle(color: Colors.white, fontSize: 16)),
// //                     ),
// //                   ),
// //
// //                   const SizedBox(height: 10),
// //                   Align(
// //                     alignment: Alignment.centerRight,
// //                     child: TextButton(
// //                       onPressed: () {
// //
// //                         Navigator.push(context, MaterialPageRoute(
// //                           builder: (context) =>forgot_password(title: '',),));
// //                       },
// //                       child: const Text("Forgot Password ?",
// //                           style: TextStyle(color: Colors.black87)),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 10),
// //
// //                   // Divider
// //                   Row(children: const <Widget>[
// //                     Expanded(child: Divider()),
// //                     Padding(
// //                       padding: EdgeInsets.symmetric(horizontal: 8),
// //                       child: Text("or"),
// //                     ),
// //                     Expanded(child: Divider()),
// //                   ]),
// //                   const SizedBox(height: 20),
// //
// //                   // Facebook Button
// //                   // SizedBox(
// //                   //   width: double.infinity,
// //                   //   child: ElevatedButton.icon(
// //                   //     onPressed: () {},
// //                   //     icon: const Icon(Icons.facebook, color: Colors.white),
// //                   //     label: const Text("Log in with Facebook"),
// //                   //     style: ElevatedButton.styleFrom(
// //                   //         backgroundColor: const Color(0xFF1877F2),
// //                   //         padding: const EdgeInsets.symmetric(vertical: 14),
// //                   //         shape: RoundedRectangleBorder(
// //                   //             borderRadius: BorderRadius.circular(8))),
// //                   //   ),
// //                   // ),
// //                   const SizedBox(height: 30),
// //
// //                   // Register Prompt
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.center,
// //                     children: [
// //                       Text("Don't have an account? ",
// //                           style: TextStyle(color: Colors.black87)),
// //
// //                       TextButton(onPressed: (){
// //                         Navigator.push(context, MaterialPageRoute(
// //                           builder: (context) =>user_signupp(title: '',),));
// //                       }, child: Text("Register",
// //                           style: TextStyle(
// //                               fontWeight: FontWeight.bold,
// //                               color: Colors.orange)),)
// //
// //
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             )
// //           ],
// //         ),
// //       ),
// //     ));
// //   }
// //
// //   void _send_data() async {
// //     String uname = _usernametextController.text;
// //     String password = _passwordtextController.text;
// //
// //     SharedPreferences sh = await SharedPreferences.getInstance();
// //     String url = sh.getString('url').toString();
// //
// //     final urls = Uri.parse('$url/applogin_post/');
// //     try {
// //       final response = await http.post(urls, body: {
// //         'Username': uname,
// //         'Password': password,
// //       });
// //       if (response.statusCode == 200) {
// //         String status = jsonDecode(response.body)['status'];
// //         String type = jsonDecode(response.body)['type'].toString();
// //         if (status == 'ok') {
// //           String lid = jsonDecode(response.body)['lid'].toString();
// //           sh.setString("lid", lid);
// //
// //           if(type == 'officer'){
// //             Navigator.push(
// //                 context,
// //                 MaterialPageRoute(builder: (context) => womenhome()));
// //           }
// //           else{
// //             Navigator.push(
// //                 context,
// //                 MaterialPageRoute(builder: (context) => user_newhome()));
// //           }
// //
// //
// //         } else {
// //           Fluttertoast.showToast(msg: 'Not Found');
// //         }
// //       } else {
// //         Fluttertoast.showToast(msg: 'Network Error');
// //       }
// //     } catch (e) {
// //       Fluttertoast.showToast(msg: e.toString());
// //     }
// //   }
// // }
//
// import 'dart:math' as math;
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:womensafety/user/newhome.dart';
// import 'package:womensafety/user/signupp.dart';
// import 'package:womensafety/womensafetyofficer/womenhome.dart';
//
//
// import 'forgot_password.dart';
// import 'main.dart';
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
// // ─── 3D Shield Light Painter ─────────────────────────────────────────────────
// class ShieldLightPainter extends CustomPainter {
//   final double pulse;
//   final double shimmer;
//   ShieldLightPainter({required this.pulse, required this.shimmer});
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final cx = size.width / 2;
//     final cy = size.height / 2;
//     const sw = 54.0, sh = 66.0;
//
//     // Glow rings
//     for (int i = 3; i >= 1; i--) {
//       canvas.drawCircle(
//         Offset(cx, cy), 52 + i * 15.0 * pulse,
//         Paint()
//           ..color = const Color(0xFFD946EF).withOpacity(0.055 * (4 - i))
//           ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14),
//       );
//     }
//
//     // Drop shadow
//     final shadowPath = _shieldPath(cx + 4, cy + 6, sw, sh);
//     canvas.drawPath(shadowPath, Paint()
//       ..color = const Color(0xFFD946EF).withOpacity(0.16)
//       ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16));
//
//     // Shield body
//     final body = _shieldPath(cx, cy, sw, sh);
//     canvas.drawPath(body, Paint()
//       ..shader = LinearGradient(
//         begin: Alignment.topLeft,
//         end: Alignment.bottomRight,
//         colors: const [Color(0xFFF0ABFC), Color(0xFFD946EF), Color(0xFF9333EA)],
//       ).createShader(Rect.fromCenter(center: Offset(cx, cy), width: sw * 2, height: sh * 2)));
//
//     // Shimmer sweep
//     canvas.save();
//     canvas.clipPath(body);
//     canvas.drawRect(
//       Rect.fromLTWH(cx - sw / 2 + sw * shimmer - 16, cy - sh, 32, sh * 2),
//       Paint()
//         ..color = Colors.white.withOpacity(0.30)
//         ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
//     );
//     canvas.restore();
//
//     // Left face (3D lighting)
//     final leftFace = Path()
//       ..moveTo(cx, cy - sh / 2)
//       ..cubicTo(cx - sw / 2, cy - sh / 2, cx - sw / 2, cy - sh / 6, cx, cy + sh / 2)
//       ..lineTo(cx, cy - sh / 2)..close();
//     canvas.drawPath(leftFace, Paint()..color = Colors.white.withOpacity(0.20));
//
//     // Top gloss
//     final gloss = Path()
//       ..moveTo(cx - sw / 2 + 8, cy - sh / 2 + 6)
//       ..quadraticBezierTo(cx, cy - sh / 2 - 2, cx + sw / 2 - 8, cy - sh / 2 + 6)
//       ..quadraticBezierTo(cx, cy - sh / 2 + 16, cx - sw / 2 + 8, cy - sh / 2 + 6)
//       ..close();
//     canvas.drawPath(gloss, Paint()..color = Colors.white.withOpacity(0.28));
//
//     // Checkmark
//     canvas.drawPath(
//       Path()
//         ..moveTo(cx - 13, cy)
//         ..lineTo(cx - 3, cy + 11)
//         ..lineTo(cx + 15, cy - 13),
//       Paint()
//         ..color = Colors.white
//         ..strokeWidth = 4
//         ..strokeCap = StrokeCap.round
//         ..strokeJoin = StrokeJoin.round
//         ..style = PaintingStyle.stroke,
//     );
//   }
//
//   Path _shieldPath(double cx, double cy, double sw, double sh) {
//     return Path()
//       ..moveTo(cx, cy - sh / 2)
//       ..cubicTo(cx + sw / 2, cy - sh / 2, cx + sw / 2, cy - sh / 6, cx, cy + sh / 2)
//       ..cubicTo(cx - sw / 2, cy - sh / 6, cx - sw / 2, cy - sh / 2, cx, cy - sh / 2)
//       ..close();
//   }
//
//   @override
//   bool shouldRepaint(_) => true;
// }
//
// // ─── Orbit Arc Painter ────────────────────────────────────────────────────────
// class ArcRingPainter extends CustomPainter {
//   final double angle;
//   final Color color;
//   final double tilt, radiusX, radiusY;
//   ArcRingPainter({required this.angle, required this.color,
//     required this.tilt, required this.radiusX, required this.radiusY});
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final cx = size.width / 2, cy = size.height / 2;
//     final path = Path();
//     for (int i = 0; i <= 360; i++) {
//       final r = i * math.pi / 180;
//       final x = cx + radiusX * math.cos(r);
//       final y = cy + radiusY * math.sin(r) * math.cos(tilt);
//       if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
//     }
//     canvas.drawPath(path, Paint()
//       ..color = color.withOpacity(0.20)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.1);
//
//     final bx = cx + radiusX * math.cos(angle);
//     final by = cy + radiusY * math.sin(angle) * math.cos(tilt);
//     canvas.drawCircle(Offset(bx, by), 7, Paint()
//       ..color = color.withOpacity(0.14)
//       ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6));
//     canvas.drawCircle(Offset(bx, by), 3.5, Paint()..color = color.withOpacity(0.65));
//     canvas.drawCircle(Offset(bx, by), 1.6, Paint()..color = Colors.white);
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
// // ─── Floating Shield Widget ───────────────────────────────────────────────────
// class _FloatingShield extends StatefulWidget {
//   final Animation<double> pulse;
//   final Animation<double> shimmer;
//   const _FloatingShield({required this.pulse, required this.shimmer});
//
//   @override
//   State<_FloatingShield> createState() => _FloatingShieldState();
// }
//
// class _FloatingShieldState extends State<_FloatingShield>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _fc;
//   late Animation<double> _float;
//
//   @override
//   void initState() {
//     super.initState();
//     _fc = AnimationController(vsync: this,
//         duration: const Duration(milliseconds: 2800))..repeat(reverse: true);
//     _float = Tween<double>(begin: -7, end: 7).animate(
//         CurvedAnimation(parent: _fc, curve: Curves.easeInOut));
//   }
//
//   @override
//   void dispose() { _fc.dispose(); super.dispose(); }
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: Listenable.merge([_float, widget.pulse, widget.shimmer]),
//       builder: (_, __) => Transform.translate(
//         offset: Offset(0, _float.value),
//         child: CustomPaint(
//           size: const Size(140, 140),
//           painter: ShieldLightPainter(
//               pulse: widget.pulse.value, shimmer: widget.shimmer.value),
//         ),
//       ),
//     );
//   }
// }
//
// // ─── Soft Card ────────────────────────────────────────────────────────────────
// class _SoftCard extends StatelessWidget {
//   final Widget child;
//   const _SoftCard({required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(22),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.92),
//         borderRadius: BorderRadius.circular(24),
//         border: Border.all(color: const Color(0xFFEDE9FE), width: 1.2),
//         boxShadow: [
//           BoxShadow(color: const Color(0xFFD946EF).withOpacity(0.08),
//               blurRadius: 28, offset: const Offset(0, 10)),
//         ],
//       ),
//       child: child,
//     );
//   }
// }
//
// // ─── Login Screen ─────────────────────────────────────────────────────────────
// class login extends StatefulWidget {
//   const login({super.key, required this.title});
//   final String title;
//
//   @override
//   State<login> createState() => _loginState();
// }
//
// class _loginState extends State<login> with TickerProviderStateMixin {
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//
//   bool _isLoading = false;
//   bool _obscurePassword = true;
//   bool _isEmailFocused = false;
//   bool _isPasswordFocused = false;
//
//   late AnimationController _waveCtrl, _pulseCtrl, _shimmerCtrl,
//       _orbitCtrl, _petalCtrl, _entranceCtrl;
//
//   late Animation<double> _pulse, _shimmer;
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
//     _pulseCtrl = AnimationController(vsync: this,
//         duration: const Duration(milliseconds: 2000))..repeat(reverse: true);
//     _shimmerCtrl = AnimationController(vsync: this,
//         duration: const Duration(milliseconds: 2600))..repeat();
//     _orbitCtrl = AnimationController(vsync: this,
//         duration: const Duration(seconds: 5))..repeat();
//     _petalCtrl = AnimationController(vsync: this,
//         duration: const Duration(seconds: 8))..repeat();
//     _entranceCtrl = AnimationController(vsync: this,
//         duration: const Duration(milliseconds: 1200));
//
//     _pulse = Tween<double>(begin: 0, end: 1).animate(
//         CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));
//     _shimmer = Tween<double>(begin: -0.3, end: 1.3).animate(
//         CurvedAnimation(parent: _shimmerCtrl, curve: Curves.easeInOut));
//     _entranceFade = Tween<double>(begin: 0, end: 1).animate(
//         CurvedAnimation(parent: _entranceCtrl,
//             curve: const Interval(0, 0.65, curve: Curves.easeOut)));
//     _entranceSlide = Tween<Offset>(
//         begin: const Offset(0, 0.35), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _entranceCtrl,
//         curve: const Interval(0.1, 0.9, curve: Curves.easeOutCubic)));
//     _entranceScale = Tween<double>(begin: 0.82, end: 1.0).animate(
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
//     for (int i = 0; i < 30; i++) {
//       _petals.add(_Petal(
//         x: _rng.nextDouble() * 420, y: _rng.nextDouble() * 900,
//         vy: 0.25 + _rng.nextDouble() * 0.5,
//         radius: _rng.nextDouble() * 7 + 3,
//         opacity: 0.07 + _rng.nextDouble() * 0.16,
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
//       if (p.y < -20) p.y = 900;
//     }
//     if (mounted) setState(() {});
//   }
//
//   @override
//   void dispose() {
//     for (final c in [_waveCtrl, _pulseCtrl, _shimmerCtrl,
//       _orbitCtrl, _petalCtrl, _entranceCtrl]) { c.dispose(); }
//     _usernameController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const IpConfigScreen()),
//         );
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xFFFDF6FF),
//         body: Stack(fit: StackFit.expand, children: [
//           // Gradient base
//           Container(
//               width: double.infinity,
//               height: double.infinity,
//               decoration: const BoxDecoration(
//             // gradient: LinearGradient(
//             //   begin: Alignment.topCenter, end: Alignment.bottomCenter,
//             //   colors: [Color(0xFFFDF6FF), Color(0xFFFAF0FF), Color(0xFFF5E6FF)],
//             // ),
//             image: DecorationImage(image: AssetImage('assets/images/w1.jpg'))
//           )),
//
//           // Animated waves
//           AnimatedBuilder(animation: _waveCtrl,
//               builder: (_, __) => CustomPaint(
//                 painter: WavePainter(_waveCtrl.value * 2 * math.pi),
//                 size: Size.infinite,
//               )),
//
//           // Floating petals
//           AnimatedBuilder(animation: _petalCtrl,
//               builder: (_, __) => CustomPaint(
//                 painter: PetalPainter(petals: _petals,
//                     tick: _petalCtrl.value * 2 * math.pi),
//                 size: Size.infinite,
//               )),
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
//                   child: SingleChildScrollView(
//                     physics: const BouncingScrollPhysics(),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 26),
//                       child: Column(children: [
//                         const SizedBox(height: 20),
//
//                         // ── 3D Shield hero ─────────────────────────────
//                         SizedBox(height: 180, child: Stack(
//                           alignment: Alignment.center,
//                           children: [
//                             AnimatedBuilder(
//                               animation: _orbitCtrl,
//                               builder: (_, __) => SizedBox(width: 210, height: 210,
//                                 child: Stack(children: [
//                                   CustomPaint(size: const Size(210, 210),
//                                       painter: ArcRingPainter(
//                                         angle: _orbitCtrl.value * 2 * math.pi,
//                                         color: const Color(0xFFD946EF),
//                                         tilt: 1.15, radiusX: 90, radiusY: 36,
//                                       )),
//                                   CustomPaint(size: const Size(210, 210),
//                                       painter: ArcRingPainter(
//                                         angle: (_orbitCtrl.value + 0.5) * 2 * math.pi,
//                                         color: const Color(0xFFF472B6),
//                                         tilt: 0.75, radiusX: 80, radiusY: 29,
//                                       )),
//                                   CustomPaint(size: const Size(210, 210),
//                                       painter: ArcRingPainter(
//                                         angle: (_orbitCtrl.value + 0.25) * 2 * math.pi,
//                                         color: const Color(0xFF9333EA),
//                                         tilt: 1.4, radiusX: 74, radiusY: 25,
//                                       )),
//                                 ]),
//                               ),
//                             ),
//                             _FloatingShield(pulse: _pulse, shimmer: _shimmer),
//                           ],
//                         )),
//
//                         const SizedBox(height: 8),
//
//                         // ── Title ──────────────────────────────────────
//                         ShaderMask(
//                           shaderCallback: (b) => const LinearGradient(
//                             colors: [Color(0xFF9333EA), Color(0xFFD946EF), Color(0xFFF472B6)],
//                           ).createShader(b),
//                           child: const Text('Welcome Back',
//                             style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800,
//                                 color: Colors.white, letterSpacing: -1.2),
//                           ),
//                         ),
//
//                         const SizedBox(height: 8),
//
//                         const Text('Sign in to continue safely',
//                             style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500,
//                                 color: Color(0xFF64748B))),
//
//                         const SizedBox(height: 28),
//
//                         // ── Login Form Card ────────────────────────────────
//                         _SoftCard(child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Email Field
//                             const Text('Email Address',
//                                 style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
//                                     color: Color(0xFF374151))),
//                             const SizedBox(height: 8),
//                             Focus(
//                               onFocusChange: (f) => setState(() => _isEmailFocused = f),
//                               child: AnimatedContainer(
//                                 duration: const Duration(milliseconds: 220),
//                                 decoration: BoxDecoration(
//                                   color: _isEmailFocused ? Colors.white : const Color(0xFFFAF5FF),
//                                   borderRadius: BorderRadius.circular(16),
//                                   border: Border.all(
//                                     color: _isEmailFocused
//                                         ? const Color(0xFFD946EF)
//                                         : const Color(0xFFE9D5FF),
//                                     width: _isEmailFocused ? 1.8 : 1.2,
//                                   ),
//                                 ),
//                                 child: TextField(
//                                   controller: _usernameController,
//                                   keyboardType: TextInputType.emailAddress,
//                                   style: const TextStyle(fontSize: 16, color: Color(0xFF1F2937)),
//                                   decoration: InputDecoration(
//                                     hintText: 'your@email.com',
//                                     hintStyle: const TextStyle(
//                                       color: Color(0xFFD8B4FE), fontSize: 15,
//                                     ),
//                                     border: InputBorder.none,
//                                     contentPadding: const EdgeInsets.symmetric(
//                                         horizontal: 18, vertical: 16),
//                                     prefixIcon: Padding(
//                                       padding: const EdgeInsets.all(12),
//                                       child: Icon(Icons.email_outlined, size: 22,
//                                           color: _isEmailFocused
//                                               ? const Color(0xFFD946EF)
//                                               : const Color(0xFFC084FC)),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//
//                             const SizedBox(height: 22),
//
//                             // Password Field
//                             const Text('Password',
//                                 style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
//                                     color: Color(0xFF374151))),
//                             const SizedBox(height: 8),
//                             Focus(
//                               onFocusChange: (f) => setState(() => _isPasswordFocused = f),
//                               child: AnimatedContainer(
//                                 duration: const Duration(milliseconds: 220),
//                                 decoration: BoxDecoration(
//                                   color: _isPasswordFocused ? Colors.white : const Color(0xFFFAF5FF),
//                                   borderRadius: BorderRadius.circular(16),
//                                   border: Border.all(
//                                     color: _isPasswordFocused
//                                         ? const Color(0xFFD946EF)
//                                         : const Color(0xFFE9D5FF),
//                                     width: _isPasswordFocused ? 1.8 : 1.2,
//                                   ),
//                                 ),
//                                 child: TextField(
//                                   controller: _passwordController,
//                                   obscureText: _obscurePassword,
//                                   style: const TextStyle(fontSize: 16, color: Color(0xFF1F2937)),
//                                   decoration: InputDecoration(
//                                     hintText: 'Enter your password',
//                                     hintStyle: const TextStyle(
//                                       color: Color(0xFFD8B4FE), fontSize: 15,
//                                     ),
//                                     border: InputBorder.none,
//                                     contentPadding: const EdgeInsets.symmetric(
//                                         horizontal: 18, vertical: 16),
//                                     prefixIcon: Padding(
//                                       padding: const EdgeInsets.all(12),
//                                       child: Icon(Icons.lock_outline, size: 22,
//                                           color: _isPasswordFocused
//                                               ? const Color(0xFFD946EF)
//                                               : const Color(0xFFC084FC)),
//                                     ),
//                                     suffixIcon: IconButton(
//                                       icon: Icon(
//                                         _obscurePassword ? Icons.visibility_off : Icons.visibility,
//                                         color: const Color(0xFFC084FC),
//                                       ),
//                                       onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//
//                             const SizedBox(height: 12),
//
//                             // Forgot Password
//                             Align(
//                               alignment: Alignment.centerRight,
//                               child: TextButton(
//                                 onPressed: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) => const forgot_password(title: ''),
//                                     ),
//                                   );
//                                 },
//                                 child: const Text(
//                                   "Forgot Password?",
//                                   style: TextStyle(
//                                     color: Color(0xFFD946EF),
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                               ),
//                             ),
//
//                             const SizedBox(height: 28),
//
//                             // Login Button
//                             AnimatedBuilder(
//                               animation: _pulse,
//                               builder: (_, __) => GestureDetector(
//                                 onTap: _isLoading ? null : _send_data,
//                                 child: AnimatedContainer(
//                                   duration: const Duration(milliseconds: 200),
//                                   height: 56,
//                                   width: double.infinity,
//                                   decoration: BoxDecoration(
//                                     gradient: LinearGradient(
//                                       begin: Alignment.topLeft,
//                                       end: Alignment.bottomRight,
//                                       colors: _isLoading
//                                           ? [const Color(0xFFE9D5FF), const Color(0xFFFCE7F3)]
//                                           : [const Color(0xFFD946EF), const Color(0xFF9333EA), const Color(0xFF7C3AED)],
//                                     ),
//                                     borderRadius: BorderRadius.circular(18),
//                                     boxShadow: _isLoading ? [] : [
//                                       BoxShadow(
//                                         color: const Color(0xFFD946EF).withOpacity(0.28 + 0.15 * _pulse.value),
//                                         blurRadius: 22, offset: const Offset(0, 8),
//                                         spreadRadius: 1,
//                                       ),
//                                     ],
//                                   ),
//                                   child: Center(child: _isLoading
//                                       ? const SizedBox(width: 22, height: 22,
//                                       child: CircularProgressIndicator(color: Colors.white,
//                                           strokeWidth: 2.5, strokeCap: StrokeCap.round))
//                                       : const Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(Icons.login_rounded, size: 20, color: Colors.white),
//                                       SizedBox(width: 10),
//                                       Text('Sign In',
//                                           style: TextStyle(fontSize: 16,
//                                               fontWeight: FontWeight.w700,
//                                               color: Colors.white)),
//                                     ],
//                                   )),
//                                 ),
//                               ),
//                             ),
//
//                             const SizedBox(height: 24),
//
//                             // Divider
//                             Row(
//                               children: [
//                                 Expanded(child: Divider(color: Colors.grey.shade200, thickness: 1)),
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                                   child: Text("OR", style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
//                                 ),
//                                 Expanded(child: Divider(color: Colors.grey.shade200, thickness: 1)),
//                               ],
//                             ),
//
//                             const SizedBox(height: 20),
//
//                             // Register Link
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 const Text(
//                                   "Don't have an account? ",
//                                   style: TextStyle(color: Color(0xFF64748B), fontSize: 14),
//                                 ),
//                                 GestureDetector(
//                                   onTap: () {
//                                     Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                         builder: (context) => const user_signupp(title: ''),
//                                       ),
//                                     );
//                                   },
//                                   child: const Text(
//                                     "Sign Up",
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       color: Color(0xFFD946EF),
//                                       fontSize: 14,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         )),
//
//                         const SizedBox(height: 20),
//
//                         // ── Footer ─────────────────────────────────────
//                         const Text(
//                           'Protecting women · one connection at a time',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(fontSize: 11.5,
//                               color: Color(0xFFC084FC),
//                               fontStyle: FontStyle.italic),
//                         ),
//
//                         const SizedBox(height: 28),
//                       ]),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ]),
//       ),
//     );
//   }
//
//   // _send_data function remains unchanged
//   Future<void> _send_data() async {
//     String uname = _usernameController.text.trim();
//     String password = _passwordController.text.trim();
//
//     if (uname.isEmpty || password.isEmpty) {
//       Fluttertoast.showToast(msg: "Please fill all fields");
//       return;
//     }
//
//     setState(() => _isLoading = true);
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String url = sh.getString('url') ?? '';
//
//       final response = await http.post(
//         Uri.parse('$url/applogin_post/'),
//         body: {'Username': uname, 'Password': password},
//       );
//
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//         String status = data['status'];
//
//         if (status == 'ok') {
//           String lid = data['lid'].toString();
//           String type = data['type'].toString();
//
//           sh.setString("lid", lid);
//           Fluttertoast.showToast(msg: "Login Successful");
//
//           if (type == 'officer') {
//             Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const WomenHome()));
//           } else {
//             Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const user_newhome()));
//           }
//         } else {
//           Fluttertoast.showToast(msg: "Invalid Credentials");
//         }
//       } else {
//         Fluttertoast.showToast(msg: "Server Error");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Network Error: $e");
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }
// }

import 'dart:math' as math;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:womensafety/user/newhome.dart';
import 'package:womensafety/user/signupp.dart';
import 'package:womensafety/womensafetyofficer/womenhome.dart';
import 'forgot_password.dart';
import 'main.dart';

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

// ─── Soft Card ────────────────────────────────────────────────────────────────
class _SoftCard extends StatelessWidget {
  final Widget child;
  const _SoftCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.94),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFEDE9FE), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFD946EF).withOpacity(0.08),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ─── Gradient Text Field ──────────────────────────────────────────────────────
class _GradientTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final VoidCallback? onTap;
  final bool readOnly;

  const _GradientTextField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.obscureText = false,
    this.onTap,
    this.readOnly = false,
  });

  @override
  State<_GradientTextField> createState() => _GradientTextFieldState();
}

class _GradientTextFieldState extends State<_GradientTextField> {
  bool _isFocused = false;
  bool _obscureText = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (f) => setState(() => _isFocused = f),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF374151),
            ),
          ),
          const SizedBox(height: 8),
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            decoration: BoxDecoration(
              color: _isFocused ? Colors.white : const Color(0xFFFAF5FF),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _isFocused
                    ? const Color(0xFFD946EF)
                    : const Color(0xFFE9D5FF),
                width: _isFocused ? 1.8 : 1.2,
              ),
              boxShadow: _isFocused ? [
                BoxShadow(
                  color: const Color(0xFFD946EF).withOpacity(0.1),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ] : [],
            ),
            child: TextFormField(
              controller: widget.controller,
              obscureText: _obscureText,
              keyboardType: widget.keyboardType,
              readOnly: widget.readOnly,
              onTap: widget.onTap,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF1F2937),
              ),
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: const TextStyle(
                  color: Color(0xFFD8B4FE),
                  fontSize: 14,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Icon(
                    widget.icon,
                    size: 20,
                    color: _isFocused
                        ? const Color(0xFFD946EF)
                        : const Color(0xFFC084FC),
                  ),
                ),
                suffixIcon: widget.obscureText
                    ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: const Color(0xFFC084FC),
                    size: 20,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Login Screen ─────────────────────────────────────────────────────────────
class login extends StatefulWidget {
  const login({super.key, required this.title});
  final String title;

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> with TickerProviderStateMixin {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;

  late AnimationController _waveCtrl, _pulseCtrl, _petalCtrl, _entranceCtrl;
  late Animation<double> _pulse;
  late Animation<double> _entranceFade, _entranceScale;
  late Animation<Offset> _entranceSlide;

  final List<_Petal> _petals = [];
  final math.Random _rng = math.Random();

  @override
  void initState() {
    super.initState();
    _waveCtrl = AnimationController(vsync: this,
        duration: const Duration(seconds: 5))..repeat();
    _pulseCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 1500))..repeat(reverse: true);
    _petalCtrl = AnimationController(vsync: this,
        duration: const Duration(seconds: 8))..repeat();
    _entranceCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 1000));

    _pulse = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));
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
    _pulseCtrl.dispose();
    _petalCtrl.dispose();
    _entranceCtrl.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const IpConfigScreen()),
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
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 40),

                          // Logo/Icon Section
                          Center(
                            child: Column(
                              children: [
                                Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [Color(0xFFD946EF), Color(0xFF9333EA)],
                                    ),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(0xFFD946EF).withOpacity(0.35),
                                        blurRadius: 25,
                                        spreadRadius: 3,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.shield_rounded,
                                    size: 50,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                ShaderMask(
                                  shaderCallback: (b) => const LinearGradient(
                                    colors: [Color(0xFF9333EA), Color(0xFFD946EF)],
                                  ).createShader(b),
                                  child: const Text(
                                    'Women Safety',
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  "Welcome Back!",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF64748B),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 40),

                          // Form Card
                          _SoftCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Email Field
                                _GradientTextField(
                                  controller: _usernameController,
                                  label: 'Email Address',
                                  hint: 'Enter your email',
                                  icon: Icons.email_outlined,
                                  keyboardType: TextInputType.emailAddress,
                                ),
                                const SizedBox(height: 20),

                                // Password Field
                                _GradientTextField(
                                  controller: _passwordController,
                                  label: 'Password',
                                  hint: 'Enter your password',
                                  icon: Icons.lock_outline,
                                  obscureText: true,
                                ),
                                const SizedBox(height: 12),

                                // Forgot Password
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const forgot_password(title: ''),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      "Forgot Password?",
                                      style: TextStyle(
                                        color: Color(0xFFD946EF),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 28),

                                // Login Button
                                AnimatedBuilder(
                                  animation: _pulse,
                                  builder: (_, __) => GestureDetector(
                                    onTap: _isLoading ? null : _send_data,
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 200),
                                      height: 56,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: _isLoading
                                              ? [const Color(0xFFE9D5FF), const Color(0xFFFCE7F3)]
                                              : [const Color(0xFFD946EF), const Color(0xFF9333EA), const Color(0xFF7C3AED)],
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                        boxShadow: _isLoading ? [] : [
                                          BoxShadow(
                                            color: const Color(0xFFD946EF).withOpacity(0.28 + 0.15 * _pulse.value),
                                            blurRadius: 22,
                                            offset: const Offset(0, 8),
                                            spreadRadius: 1,
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: _isLoading
                                            ? const SizedBox(
                                          width: 24,
                                          height: 24,
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2.5,
                                            strokeCap: StrokeCap.round,
                                          ),
                                        )
                                            : const Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.login_rounded,
                                              size: 20,
                                              color: Colors.white,
                                            ),
                                            SizedBox(width: 10),
                                            Text(
                                              'Sign In',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 24),

                                // Divider
                                Row(
                                  children: [
                                    Expanded(
                                      child: Divider(
                                        color: Colors.grey.shade200,
                                        thickness: 1,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16),
                                      child: Text(
                                        "OR",
                                        style: TextStyle(
                                          color: Colors.grey.shade400,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Divider(
                                        color: Colors.grey.shade200,
                                        thickness: 1,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 20),

                                // Register Link
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      "Don't have an account? ",
                                      style: TextStyle(
                                        color: Color(0xFF64748B),
                                        fontSize: 14,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const user_signupp(title: ''),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        "Create Account",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFD946EF),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 30),

                          // Footer
                          const Text(
                            'Your safety is our priority',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFFC084FC),
                              fontStyle: FontStyle.italic,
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
      ),
    );
  }

  Future<void> _send_data() async {
    String uname = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    if (uname.isEmpty || password.isEmpty) {
      SnackBar(
        content: Text('Please fill all fields'),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url') ?? '';

      final response = await http.post(
        Uri.parse('$url/applogin_post/'),
        body: {'Username': uname, 'Password': password},
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        String status = data['status'];

        if (status == 'ok') {
          String lid = data['lid'].toString();
          String type = data['type'].toString();

          sh.setString("lid", lid);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Login Successful'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );

          if (type == 'officer') {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const womenhome()),);
            // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const womenhome()),);
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const user_newhome()),
            );
          }
        } else {


          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Invalid Credentials'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Server Error'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );


      }
    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Network Error: $e'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }
}