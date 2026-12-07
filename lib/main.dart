// // import 'package:flutter/material.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// //
// // import 'login.dart';
// //
// // void main() {
// //   runApp(const MyApp());
// // }
// //
// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'Flutter Demo',
// //       theme: ThemeData(
// //         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
// //         useMaterial3: true,
// //       ),
// //       home: const MyHomePage(title: 'IP Page'),
// //     );
// //   }
// // }
// //
// // class MyHomePage extends StatefulWidget {
// //   const MyHomePage({super.key, required this.title});
// //
// //   final String title;
// //
// //   @override
// //   State<MyHomePage> createState() => _MyHomePageState();
// // }
// //
// // class _MyHomePageState extends State<MyHomePage> {
// //   // ✅ Create a TextEditingController
// //   final TextEditingController _textController = TextEditingController();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
// //         title: Text(widget.title),
// //       ),
// //       body: Center(
// //         child: Padding(
// //           padding: const EdgeInsets.all(16.0),
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: <Widget>[
// //               // ✅ TextField with controller
// //               TextField(
// //                 controller: _textController,
// //                 decoration: const InputDecoration(
// //                   labelText: 'Enter Your Ip Address',
// //                   border: OutlineInputBorder(),
// //                 ),
// //               ),
// //               const SizedBox(height: 20),
// //               // ✅ ElevatedButton
// //               ElevatedButton(
// //                 onPressed: () {
// //                   _send_data();
// //                 },
// //                 child: const Text('Submit'),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   void _send_data() async{
// //     SharedPreferences sh = await SharedPreferences.getInstance();
// //     sh.setString('url', 'http://${_textController.text}:8000/myapp');
// //     sh.setString('img_url', 'http://${_textController.text}:8000');
// //     Navigator.push(context, MaterialPageRoute(
// //       builder: (context) =>login(title: '',),));
// //
// //   }
// //
// // }
//
//
// import 'dart:math' as math;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:womensafety/user/shake_service.dart';
// import 'login.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'SheSafe',
//       theme: ThemeData(
//         brightness: Brightness.light,
//         scaffoldBackgroundColor: const Color(0xFFFDF6FF),
//         useMaterial3: true,
//       ),
//       home: const IpConfigScreen(),
//       debugShowCheckedModeBanner: false,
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
// // ─── Chip ─────────────────────────────────────────────────────────────────────
// class _Chip extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   const _Chip(this.icon, this.label);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFDF4FF),
//         borderRadius: BorderRadius.circular(22),
//         border: Border.all(color: const Color(0xFFE9D5FF), width: 1),
//         boxShadow: [
//           BoxShadow(color: const Color(0xFFD946EF).withOpacity(0.07),
//               blurRadius: 8, offset: const Offset(0, 3)),
//         ],
//       ),
//       child: Row(mainAxisSize: MainAxisSize.min, children: [
//         Icon(icon, size: 12, color: const Color(0xFFD946EF)),
//         const SizedBox(width: 5),
//         Text(label, style: const TextStyle(
//           fontSize: 11, fontWeight: FontWeight.w700,
//           color: Color(0xFF7C3AED), letterSpacing: 0.3,
//         )),
//       ]),
//     );
//   }
// }
//
// // ─── Main Screen ──────────────────────────────────────────────────────────────
// class IpConfigScreen extends StatefulWidget {
//   const IpConfigScreen({super.key});
//
//   @override
//   State<IpConfigScreen> createState() => _IpConfigScreenState();
// }
//
// class _IpConfigScreenState extends State<IpConfigScreen>
//     with TickerProviderStateMixin {
//   final TextEditingController _ipController = TextEditingController();
//   bool _isLoading = false;
//   bool _isFocused = false;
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
//   final ShakeService _shakeService = ShakeService();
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
//     _ipController.dispose();
//     super.dispose();
//   }
//
//   Future<void> _saveIpAddress() async {
//     if (_ipController.text.trim().isEmpty) {
//       _showError('Please enter the server IP address'); return;
//     }
//     setState(() => _isLoading = true);
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString('url',
//           'http://${_ipController.text.trim()}:8000/myapp');
//       await prefs.setString('img_url',
//           'http://${_ipController.text.trim()}:8000');
//       if (mounted) {
//         await Future.delayed(const Duration(milliseconds: 600));
//         if (mounted) {
//           Navigator.pushReplacement(context, PageRouteBuilder(
//             pageBuilder: (_, __, ___) => const LoginScreen(),
//             transitionDuration: const Duration(milliseconds: 650),
//             transitionsBuilder: (_, anim, __, child) => FadeTransition(
//               opacity: anim,
//               child: SlideTransition(
//                 position: Tween<Offset>(
//                     begin: const Offset(0, 0.05), end: Offset.zero)
//                     .animate(CurvedAnimation(parent: anim,
//                     curve: Curves.easeOut)),
//                 child: child,
//               ),
//             ),
//           ));
//         }
//       }
//     } catch (_) {
//       if (mounted) _showError('Connection failed. Check IP and try again.');
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }
//
//   void _showError(String msg) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//       content: Row(children: [
//         const Icon(Icons.error_outline_rounded, color: Colors.white, size: 18),
//         const SizedBox(width: 10),
//         Expanded(child: Text(msg)),
//       ]),
//       backgroundColor: const Color(0xFF9333EA),
//       behavior: SnackBarBehavior.floating,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//       margin: const EdgeInsets.all(16),
//       duration: const Duration(seconds: 3),
//     ));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFDF6FF),
//       navigatorKey: _shakeService.navigatorKey,
//       body: Stack(fit: StackFit.expand, children: [
//
//         // Gradient base
//         Container(decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter, end: Alignment.bottomCenter,
//             colors: [Color(0xFFFDF6FF), Color(0xFFFAF0FF), Color(0xFFF5E6FF)],
//           ),
//         )),
//
//         // Animated waves
//         AnimatedBuilder(animation: _waveCtrl,
//             builder: (_, __) => CustomPaint(
//               painter: WavePainter(_waveCtrl.value * 2 * math.pi),
//               size: Size.infinite,
//             )),
//
//         // Floating petals
//         AnimatedBuilder(animation: _petalCtrl,
//             builder: (_, __) => CustomPaint(
//               painter: PetalPainter(petals: _petals,
//                   tick: _petalCtrl.value * 2 * math.pi),
//               size: Size.infinite,
//             )),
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
//                     padding: const EdgeInsets.symmetric(horizontal: 26),
//                     child: Column(children: [
//
//                       const SizedBox(height: 30),
//
//                       // ── 3D Shield hero ─────────────────────────────
//                       SizedBox(height: 210, child: Stack(
//                         alignment: Alignment.center,
//                         children: [
//                           AnimatedBuilder(
//                             animation: _orbitCtrl,
//                             builder: (_, __) => SizedBox(width: 210, height: 210,
//                               child: Stack(children: [
//                                 CustomPaint(size: const Size(210, 210),
//                                     painter: ArcRingPainter(
//                                       angle: _orbitCtrl.value * 2 * math.pi,
//                                       color: const Color(0xFFD946EF),
//                                       tilt: 1.15, radiusX: 90, radiusY: 36,
//                                     )),
//                                 CustomPaint(size: const Size(210, 210),
//                                     painter: ArcRingPainter(
//                                       angle: (_orbitCtrl.value + 0.5) * 2 * math.pi,
//                                       color: const Color(0xFFF472B6),
//                                       tilt: 0.75, radiusX: 80, radiusY: 29,
//                                     )),
//                                 CustomPaint(size: const Size(210, 210),
//                                     painter: ArcRingPainter(
//                                       angle: (_orbitCtrl.value + 0.25) * 2 * math.pi,
//                                       color: const Color(0xFF9333EA),
//                                       tilt: 1.4, radiusX: 74, radiusY: 25,
//                                     )),
//                               ]),
//                             ),
//                           ),
//                           _FloatingShield(pulse: _pulse, shimmer: _shimmer),
//                         ],
//                       )),
//
//                       const SizedBox(height: 16),
//
//                       // ── Title ──────────────────────────────────────
//                       ShaderMask(
//                         shaderCallback: (b) => const LinearGradient(
//                           colors: [Color(0xFF9333EA), Color(0xFFD946EF),
//                             Color(0xFFF472B6)],
//                         ).createShader(b),
//                         child: const Text('SheSafe',
//                           style: TextStyle(fontSize: 50, fontWeight: FontWeight.w900,
//                               color: Colors.white, letterSpacing: -2.5, height: 1),
//                         ),
//                       ),
//
//                       const SizedBox(height: 5),
//
//                       const Text('YOUR SAFETY · OUR PRIORITY',
//                           style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700,
//                               color: Color(0xFFAB40C4), letterSpacing: 3.2)),
//
//                       const SizedBox(height: 11),
//
//                       // ── Status pill ────────────────────────────────
//                       AnimatedBuilder(
//                         animation: _pulse,
//                         builder: (_, __) => Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 14, vertical: 6),
//                           decoration: BoxDecoration(
//                             color: const Color(0xFFF0FDF4),
//                             borderRadius: BorderRadius.circular(30),
//                             border: Border.all(
//                               color: const Color(0xFF86EFAC).withOpacity(
//                                   0.45 + 0.4 * _pulse.value),
//                               width: 1,
//                             ),
//                           ),
//                           child: Row(mainAxisSize: MainAxisSize.min, children: [
//                             Container(
//                               width: 7, height: 7,
//                               decoration: BoxDecoration(
//                                 color: Color.lerp(const Color(0xFF22C55E),
//                                     const Color(0xFF4ADE80), _pulse.value),
//                                 shape: BoxShape.circle,
//                                 boxShadow: [BoxShadow(
//                                   color: const Color(0xFF22C55E)
//                                       .withOpacity(0.55 * _pulse.value),
//                                   blurRadius: 6, spreadRadius: 1,
//                                 )],
//                               ),
//                             ),
//                             const SizedBox(width: 7),
//                             const Text('Secure channel ready',
//                                 style: TextStyle(fontSize: 11.5,
//                                     fontWeight: FontWeight.w600,
//                                     color: Color(0xFF16A34A), letterSpacing: 0.3)),
//                           ]),
//                         ),
//                       ),
//
//                       const SizedBox(height: 30),
//
//                       // ── Config card ────────────────────────────────
//                       _SoftCard(child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(children: [
//                             Container(
//                               padding: const EdgeInsets.all(7),
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFFF3E8FF),
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               child: const Icon(Icons.settings_ethernet_rounded,
//                                   size: 16, color: Color(0xFF9333EA)),
//                             ),
//                             const SizedBox(width: 10),
//                             const Text('SERVER CONFIGURATION',
//                                 style: TextStyle(fontSize: 10,
//                                     fontWeight: FontWeight.w800,
//                                     color: Color(0xFF9333EA), letterSpacing: 2.2)),
//                           ]),
//
//                           const SizedBox(height: 16),
//
//                           Focus(
//                             onFocusChange: (f) =>
//                                 setState(() => _isFocused = f),
//                             child: AnimatedContainer(
//                               duration: const Duration(milliseconds: 220),
//                               decoration: BoxDecoration(
//                                 color: _isFocused
//                                     ? Colors.white : const Color(0xFFFAF5FF),
//                                 borderRadius: BorderRadius.circular(16),
//                                 border: Border.all(
//                                   color: _isFocused
//                                       ? const Color(0xFFD946EF)
//                                       : const Color(0xFFE9D5FF),
//                                   width: _isFocused ? 1.8 : 1.2,
//                                 ),
//                                 boxShadow: _isFocused ? [BoxShadow(
//                                   color: const Color(0xFFD946EF).withOpacity(0.13),
//                                   blurRadius: 18, spreadRadius: 1,
//                                 )] : [],
//                               ),
//                               child: TextField(
//                                 controller: _ipController,
//                                 keyboardType: TextInputType.number,
//                                 style: const TextStyle(
//                                   fontSize: 17, color: Color(0xFF1C1917),
//                                   fontWeight: FontWeight.w500,
//                                   letterSpacing: 1.4, fontFamily: 'monospace',
//                                 ),
//                                 decoration: InputDecoration(
//                                   hintText: '192.168.1.100',
//                                   hintStyle: const TextStyle(
//                                     color: Color(0xFFD8B4FE), fontSize: 17,
//                                     fontFamily: 'monospace', letterSpacing: 1.4,
//                                   ),
//                                   border: InputBorder.none,
//                                   contentPadding: const EdgeInsets.symmetric(
//                                       horizontal: 18, vertical: 16),
//                                   prefixIcon: Padding(
//                                     padding: const EdgeInsets.all(14),
//                                     child: Icon(Icons.router_rounded, size: 20,
//                                         color: _isFocused
//                                             ? const Color(0xFFD946EF)
//                                             : const Color(0xFFC084FC)),
//                                   ),
//                                 ),
//                                 onSubmitted: (_) => _saveIpAddress(),
//                               ),
//                             ),
//                           ),
//
//                           const SizedBox(height: 10),
//                           const Row(children: [
//                             Icon(Icons.info_outline_rounded, size: 13,
//                                 color: Color(0xFFD8B4FE)),
//                             SizedBox(width: 6),
//                             Text('Enter your Django backend server IP',
//                                 style: TextStyle(fontSize: 11.5,
//                                     color: Color(0xFFA78BFA))),
//                           ]),
//                         ],
//                       )),
//
//                       const SizedBox(height: 16),
//
//                       // ── Connect button ─────────────────────────────
//                       AnimatedBuilder(
//                         animation: _pulse,
//                         builder: (_, __) => GestureDetector(
//                           onTap: _isLoading ? null : _saveIpAddress,
//                           child: AnimatedContainer(
//                             duration: const Duration(milliseconds: 200),
//                             height: 58,
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 begin: Alignment.topLeft,
//                                 end: Alignment.bottomRight,
//                                 colors: _isLoading
//                                     ? [const Color(0xFFE9D5FF),
//                                   const Color(0xFFFCE7F3)]
//                                     : [const Color(0xFFD946EF),
//                                   const Color(0xFF9333EA),
//                                   const Color(0xFF7C3AED)],
//                               ),
//                               borderRadius: BorderRadius.circular(18),
//                               boxShadow: _isLoading ? [] : [
//                                 BoxShadow(
//                                   color: const Color(0xFFD946EF).withOpacity(
//                                       0.28 + 0.15 * _pulse.value),
//                                   blurRadius: 22, offset: const Offset(0, 8),
//                                   spreadRadius: 1,
//                                 ),
//                               ],
//                             ),
//                             child: Center(child: _isLoading
//                                 ? const SizedBox(width: 22, height: 22,
//                                 child: CircularProgressIndicator(color: Colors.white,
//                                     strokeWidth: 2.5, strokeCap: StrokeCap.round))
//                                 : const Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(Icons.shield_rounded, size: 20,
//                                     color: Colors.white),
//                                 SizedBox(width: 10),
//                                 Text('Establish Secure Connection',
//                                     style: TextStyle(fontSize: 15,
//                                         fontWeight: FontWeight.w700,
//                                         color: Colors.white, letterSpacing: 0.3)),
//                               ],
//                             )),
//                           ),
//                         ),
//                       ),
//
//                       const SizedBox(height: 22),
//
//                       // ── Chips ──────────────────────────────────────
//                       Wrap(
//                         alignment: WrapAlignment.center,
//                         spacing: 10, runSpacing: 8,
//                         children: const [
//                           _Chip(Icons.lock_rounded, 'AES-256'),
//                           _Chip(Icons.verified_user_rounded, 'TLS 1.3'),
//                           _Chip(Icons.gps_fixed_rounded, 'GPS Ready'),
//                           _Chip(Icons.notifications_active_rounded, 'SOS Alert'),
//                         ],
//                       ),
//
//                       const SizedBox(height: 20),
//
//                       // ── Footer ─────────────────────────────────────
//                       const Text(
//                         'Protecting women · one connection at a time',
//                         textAlign: TextAlign.center,
//                         style: TextStyle(fontSize: 11.5,
//                             color: Color(0xFFC084FC),
//                             fontStyle: FontStyle.italic),
//                       ),
//
//                       const SizedBox(height: 32),
//                     ]),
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
// // ─── Login Screen Wrapper ─────────────────────────────────────────────────────
// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) => login(title: '');
// }


import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:womensafety/user/shake_service.dart';
import 'login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SheSafe',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFDF6FF),
        useMaterial3: true,
      ),
      home: const IpConfigScreen(),
      debugShowCheckedModeBanner: false,
      navigatorKey: ShakeService().navigatorKey,  // ✅ Move navigatorKey here
    );
  }
}

// ... rest of your code remains the same ...

class IpConfigScreen extends StatefulWidget {
  const IpConfigScreen({super.key});

  @override
  State<IpConfigScreen> createState() => _IpConfigScreenState();
}

class _IpConfigScreenState extends State<IpConfigScreen>
    with TickerProviderStateMixin {
  final TextEditingController _ipController = TextEditingController();
  bool _isLoading = false;
  bool _isFocused = false;

  late AnimationController _waveCtrl, _pulseCtrl, _shimmerCtrl,
      _orbitCtrl, _petalCtrl, _entranceCtrl;

  late Animation<double> _pulse, _shimmer;
  late Animation<double> _entranceFade, _entranceScale;
  late Animation<Offset> _entranceSlide;

  final List<_Petal> _petals = [];
  final math.Random _rng = math.Random();

  final ShakeService _shakeService = ShakeService();

  @override
  void initState() {
    super.initState();
    _shakeService.initialize();
    _waveCtrl = AnimationController(vsync: this,
        duration: const Duration(seconds: 5))..repeat();
    _pulseCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 2000))..repeat(reverse: true);
    _shimmerCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 2600))..repeat();
    _orbitCtrl = AnimationController(vsync: this,
        duration: const Duration(seconds: 5))..repeat();
    _petalCtrl = AnimationController(vsync: this,
        duration: const Duration(seconds: 8))..repeat();
    _entranceCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 1200));

    _pulse = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));
    _shimmer = Tween<double>(begin: -0.3, end: 1.3).animate(
        CurvedAnimation(parent: _shimmerCtrl, curve: Curves.easeInOut));
    _entranceFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _entranceCtrl,
            curve: const Interval(0, 0.65, curve: Curves.easeOut)));
    _entranceSlide = Tween<Offset>(
        begin: const Offset(0, 0.35), end: Offset.zero)
        .animate(CurvedAnimation(parent: _entranceCtrl,
        curve: const Interval(0.1, 0.9, curve: Curves.easeOutCubic)));
    _entranceScale = Tween<double>(begin: 0.82, end: 1.0).animate(
        CurvedAnimation(parent: _entranceCtrl,
            curve: const Interval(0.1, 0.85, curve: Curves.easeOutBack)));

    _spawnPetals();
    _petalCtrl.addListener(_floatPetals);
    _entranceCtrl.forward();
  }

  void _spawnPetals() {
    final colors = [const Color(0xFFF0ABFC), const Color(0xFFFDA4AF),
      const Color(0xFFC084FC), const Color(0xFFFBCFE8), const Color(0xFFE879F9)];
    for (int i = 0; i < 30; i++) {
      _petals.add(_Petal(
        x: _rng.nextDouble() * 420, y: _rng.nextDouble() * 900,
        vy: 0.25 + _rng.nextDouble() * 0.5,
        radius: _rng.nextDouble() * 7 + 3,
        opacity: 0.07 + _rng.nextDouble() * 0.16,
        wobble: _rng.nextDouble() * math.pi * 2,
        wobbleSpeed: 0.4 + _rng.nextDouble() * 0.8,
        color: colors[_rng.nextInt(colors.length)],
      ));
    }
  }

  void _floatPetals() {
    for (final p in _petals) {
      p.y -= p.vy;
      if (p.y < -20) p.y = 900;
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    for (final c in [_waveCtrl, _pulseCtrl, _shimmerCtrl,
      _orbitCtrl, _petalCtrl, _entranceCtrl]) { c.dispose(); }
    _ipController.dispose();
    super.dispose();
  }

  Future<void> _saveIpAddress() async {
    if (_ipController.text.trim().isEmpty) {
      _showError('Please enter the server IP address'); return;
    }
    setState(() => _isLoading = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('url',
          'http://${_ipController.text.trim()}:8000/myapp');
      await prefs.setString('img_url',
          'http://${_ipController.text.trim()}:8000');
      if (mounted) {
        await Future.delayed(const Duration(milliseconds: 600));
        if (mounted) {
          Navigator.pushReplacement(context, PageRouteBuilder(
            pageBuilder: (_, __, ___) => const LoginScreen(),
            transitionDuration: const Duration(milliseconds: 650),
            transitionsBuilder: (_, anim, __, child) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                    begin: const Offset(0, 0.05), end: Offset.zero)
                    .animate(CurvedAnimation(parent: anim,
                    curve: Curves.easeOut)),
                child: child,
              ),
            ),
          ));
        }
      }
    } catch (_) {
      if (mounted) _showError('Connection failed. Check IP and try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(children: [
        const Icon(Icons.error_outline_rounded, color: Colors.white, size: 18),
        const SizedBox(width: 10),
        Expanded(child: Text(msg)),
      ]),
      backgroundColor: const Color(0xFF9333EA),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6FF),
      // ✅ Remove navigatorKey from here
      body: Stack(fit: StackFit.expand, children: [

        // Gradient base
        Container(decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Color(0xFFFDF6FF), Color(0xFFFAF0FF), Color(0xFFF5E6FF)],
          ),
        )),

        // Animated waves
        AnimatedBuilder(animation: _waveCtrl,
            builder: (_, __) => CustomPaint(
              painter: WavePainter(_waveCtrl.value * 2 * math.pi),
              size: Size.infinite,
            )),

        // Floating petals
        AnimatedBuilder(animation: _petalCtrl,
            builder: (_, __) => CustomPaint(
              painter: PetalPainter(petals: _petals,
                  tick: _petalCtrl.value * 2 * math.pi),
              size: Size.infinite,
            )),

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
                    padding: const EdgeInsets.symmetric(horizontal: 26),
                    child: Column(children: [

                      const SizedBox(height: 30),

                      // ── 3D Shield hero ─────────────────────────────
                      SizedBox(height: 210, child: Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedBuilder(
                            animation: _orbitCtrl,
                            builder: (_, __) => SizedBox(width: 210, height: 210,
                              child: Stack(children: [
                                CustomPaint(size: const Size(210, 210),
                                    painter: ArcRingPainter(
                                      angle: _orbitCtrl.value * 2 * math.pi,
                                      color: const Color(0xFFD946EF),
                                      tilt: 1.15, radiusX: 90, radiusY: 36,
                                    )),
                                CustomPaint(size: const Size(210, 210),
                                    painter: ArcRingPainter(
                                      angle: (_orbitCtrl.value + 0.5) * 2 * math.pi,
                                      color: const Color(0xFFF472B6),
                                      tilt: 0.75, radiusX: 80, radiusY: 29,
                                    )),
                                CustomPaint(size: const Size(210, 210),
                                    painter: ArcRingPainter(
                                      angle: (_orbitCtrl.value + 0.25) * 2 * math.pi,
                                      color: const Color(0xFF9333EA),
                                      tilt: 1.4, radiusX: 74, radiusY: 25,
                                    )),
                              ]),
                            ),
                          ),
                          _FloatingShield(pulse: _pulse, shimmer: _shimmer),
                        ],
                      )),

                      const SizedBox(height: 16),

                      // ── Title ──────────────────────────────────────
                      ShaderMask(
                        shaderCallback: (b) => const LinearGradient(
                          colors: [Color(0xFF9333EA), Color(0xFFD946EF),
                            Color(0xFFF472B6)],
                        ).createShader(b),
                        child: const Text('SheSafe',
                          style: TextStyle(fontSize: 50, fontWeight: FontWeight.w900,
                              color: Colors.white, letterSpacing: -2.5, height: 1),
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text('YOUR SAFETY · OUR PRIORITY',
                          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700,
                              color: Color(0xFFAB40C4), letterSpacing: 3.2)),

                      const SizedBox(height: 11),

                      // ── Status pill ────────────────────────────────
                      AnimatedBuilder(
                        animation: _pulse,
                        builder: (_, __) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0FDF4),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: const Color(0xFF86EFAC).withOpacity(
                                  0.45 + 0.4 * _pulse.value),
                              width: 1,
                            ),
                          ),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            Container(
                              width: 7, height: 7,
                              decoration: BoxDecoration(
                                color: Color.lerp(const Color(0xFF22C55E),
                                    const Color(0xFF4ADE80), _pulse.value),
                                shape: BoxShape.circle,
                                boxShadow: [BoxShadow(
                                  color: const Color(0xFF22C55E)
                                      .withOpacity(0.55 * _pulse.value),
                                  blurRadius: 6, spreadRadius: 1,
                                )],
                              ),
                            ),
                            const SizedBox(width: 7),
                            const Text('Secure channel ready',
                                style: TextStyle(fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF16A34A), letterSpacing: 0.3)),
                          ]),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // ── Config card ────────────────────────────────
                      _SoftCard(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            Container(
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3E8FF),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.settings_ethernet_rounded,
                                  size: 16, color: Color(0xFF9333EA)),
                            ),
                            const SizedBox(width: 10),
                            const Text('SERVER CONFIGURATION',
                                style: TextStyle(fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF9333EA), letterSpacing: 2.2)),
                          ]),

                          const SizedBox(height: 16),

                          Focus(
                            onFocusChange: (f) =>
                                setState(() => _isFocused = f),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              decoration: BoxDecoration(
                                color: _isFocused
                                    ? Colors.white : const Color(0xFFFAF5FF),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: _isFocused
                                      ? const Color(0xFFD946EF)
                                      : const Color(0xFFE9D5FF),
                                  width: _isFocused ? 1.8 : 1.2,
                                ),
                                boxShadow: _isFocused ? [BoxShadow(
                                  color: const Color(0xFFD946EF).withOpacity(0.13),
                                  blurRadius: 18, spreadRadius: 1,
                                )] : [],
                              ),
                              child: TextField(
                                controller: _ipController,
                                keyboardType: TextInputType.number,
                                style: const TextStyle(
                                  fontSize: 17, color: Color(0xFF1C1917),
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 1.4, fontFamily: 'monospace',
                                ),
                                decoration: InputDecoration(
                                  hintText: '192.168.1.100',
                                  hintStyle: const TextStyle(
                                    color: Color(0xFFD8B4FE), fontSize: 17,
                                    fontFamily: 'monospace', letterSpacing: 1.4,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 18, vertical: 16),
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.all(14),
                                    child: Icon(Icons.router_rounded, size: 20,
                                        color: _isFocused
                                            ? const Color(0xFFD946EF)
                                            : const Color(0xFFC084FC)),
                                  ),
                                ),
                                onSubmitted: (_) => _saveIpAddress(),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),
                          const Row(children: [
                            Icon(Icons.info_outline_rounded, size: 13,
                                color: Color(0xFFD8B4FE)),
                            SizedBox(width: 6),
                            Text('Enter your Django backend server IP',
                                style: TextStyle(fontSize: 11.5,
                                    color: Color(0xFFA78BFA))),
                          ]),
                        ],
                      )),

                      const SizedBox(height: 16),

                      // ── Connect button ─────────────────────────────
                      AnimatedBuilder(
                        animation: _pulse,
                        builder: (_, __) => GestureDetector(
                          onTap: _isLoading ? null : _saveIpAddress,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            height: 58,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: _isLoading
                                    ? [const Color(0xFFE9D5FF),
                                  const Color(0xFFFCE7F3)]
                                    : [const Color(0xFFD946EF),
                                  const Color(0xFF9333EA),
                                  const Color(0xFF7C3AED)],
                              ),
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: _isLoading ? [] : [
                                BoxShadow(
                                  color: const Color(0xFFD946EF).withOpacity(
                                      0.28 + 0.15 * _pulse.value),
                                  blurRadius: 22, offset: const Offset(0, 8),
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Center(child: _isLoading
                                ? const SizedBox(width: 22, height: 22,
                                child: CircularProgressIndicator(color: Colors.white,
                                    strokeWidth: 2.5, strokeCap: StrokeCap.round))
                                : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.shield_rounded, size: 20,
                                    color: Colors.white),
                                SizedBox(width: 10),
                                Text('Establish Secure Connection',
                                    style: TextStyle(fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white, letterSpacing: 0.3)),
                              ],
                            )),
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      // ── Chips ──────────────────────────────────────
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 10, runSpacing: 8,
                        children: const [
                          _Chip(Icons.lock_rounded, 'AES-256'),
                          _Chip(Icons.verified_user_rounded, 'TLS 1.3'),
                          _Chip(Icons.gps_fixed_rounded, 'GPS Ready'),
                          _Chip(Icons.notifications_active_rounded, 'SOS Alert'),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // ── Footer ─────────────────────────────────────
                      const Text(
                        'Protecting women · one connection at a time',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11.5,
                            color: Color(0xFFC084FC),
                            fontStyle: FontStyle.italic),
                      ),

                      const SizedBox(height: 32),
                    ]),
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

// ─── Login Screen Wrapper ─────────────────────────────────────────────────────
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => login(title: '');
}


// ─── Chip ─────────────────────────────────────────────────────────────────────
class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Chip(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF4FF),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE9D5FF), width: 1),
        boxShadow: [
          BoxShadow(color: const Color(0xFFD946EF).withOpacity(0.07),
              blurRadius: 8, offset: const Offset(0, 3)),
        ],
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 12, color: const Color(0xFFD946EF)),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(
          fontSize: 11, fontWeight: FontWeight.w700,
          color: Color(0xFF7C3AED), letterSpacing: 0.3,
        )),
      ]),
    );
  }
}

// ─── Orbit Arc Painter ────────────────────────────────────────────────────────
class ArcRingPainter extends CustomPainter {
  final double angle;
  final Color color;
  final double tilt, radiusX, radiusY;
  ArcRingPainter({required this.angle, required this.color,
    required this.tilt, required this.radiusX, required this.radiusY});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2, cy = size.height / 2;
    final path = Path();
    for (int i = 0; i <= 360; i++) {
      final r = i * math.pi / 180;
      final x = cx + radiusX * math.cos(r);
      final y = cy + radiusY * math.sin(r) * math.cos(tilt);
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    canvas.drawPath(path, Paint()
      ..color = color.withOpacity(0.20)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1);

    final bx = cx + radiusX * math.cos(angle);
    final by = cy + radiusY * math.sin(angle) * math.cos(tilt);
    canvas.drawCircle(Offset(bx, by), 7, Paint()
      ..color = color.withOpacity(0.14)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6));
    canvas.drawCircle(Offset(bx, by), 3.5, Paint()..color = color.withOpacity(0.65));
    canvas.drawCircle(Offset(bx, by), 1.6, Paint()..color = Colors.white);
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

// ─── Floating Shield Widget ───────────────────────────────────────────────────
class _FloatingShield extends StatefulWidget {
  final Animation<double> pulse;
  final Animation<double> shimmer;
  const _FloatingShield({required this.pulse, required this.shimmer});

  @override
  State<_FloatingShield> createState() => _FloatingShieldState();
}

class _FloatingShieldState extends State<_FloatingShield>
    with SingleTickerProviderStateMixin {
  late AnimationController _fc;
  late Animation<double> _float;

  @override
  void initState() {
    super.initState();
    _fc = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 2800))..repeat(reverse: true);
    _float = Tween<double>(begin: -7, end: 7).animate(
        CurvedAnimation(parent: _fc, curve: Curves.easeInOut));
  }

  @override
  void dispose() { _fc.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_float, widget.pulse, widget.shimmer]),
      builder: (_, __) => Transform.translate(
        offset: Offset(0, _float.value),
        child: CustomPaint(
          size: const Size(140, 140),
          painter: ShieldLightPainter(
              pulse: widget.pulse.value, shimmer: widget.shimmer.value),
        ),
      ),
    );
  }
}

// ─── Soft Card ────────────────────────────────────────────────────────────────
class _SoftCard extends StatelessWidget {
  final Widget child;
  const _SoftCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEDE9FE), width: 1.2),
        boxShadow: [
          BoxShadow(color: const Color(0xFFD946EF).withOpacity(0.08),
              blurRadius: 28, offset: const Offset(0, 10)),
        ],
      ),
      child: child,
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



// ─── 3D Shield Light Painter ─────────────────────────────────────────────────
class ShieldLightPainter extends CustomPainter {
  final double pulse;
  final double shimmer;
  ShieldLightPainter({required this.pulse, required this.shimmer});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    const sw = 54.0, sh = 66.0;

    // Glow rings
    for (int i = 3; i >= 1; i--) {
      canvas.drawCircle(
        Offset(cx, cy), 52 + i * 15.0 * pulse,
        Paint()
          ..color = const Color(0xFFD946EF).withOpacity(0.055 * (4 - i))
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14),
      );
    }

    // Drop shadow
    final shadowPath = _shieldPath(cx + 4, cy + 6, sw, sh);
    canvas.drawPath(shadowPath, Paint()
      ..color = const Color(0xFFD946EF).withOpacity(0.16)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16));

    // Shield body
    final body = _shieldPath(cx, cy, sw, sh);
    canvas.drawPath(body, Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: const [Color(0xFFF0ABFC), Color(0xFFD946EF), Color(0xFF9333EA)],
      ).createShader(Rect.fromCenter(center: Offset(cx, cy), width: sw * 2, height: sh * 2)));

    // Shimmer sweep
    canvas.save();
    canvas.clipPath(body);
    canvas.drawRect(
      Rect.fromLTWH(cx - sw / 2 + sw * shimmer - 16, cy - sh, 32, sh * 2),
      Paint()
        ..color = Colors.white.withOpacity(0.30)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.restore();

    // Left face (3D lighting)
    final leftFace = Path()
      ..moveTo(cx, cy - sh / 2)
      ..cubicTo(cx - sw / 2, cy - sh / 2, cx - sw / 2, cy - sh / 6, cx, cy + sh / 2)
      ..lineTo(cx, cy - sh / 2)..close();
    canvas.drawPath(leftFace, Paint()..color = Colors.white.withOpacity(0.20));

    // Top gloss
    final gloss = Path()
      ..moveTo(cx - sw / 2 + 8, cy - sh / 2 + 6)
      ..quadraticBezierTo(cx, cy - sh / 2 - 2, cx + sw / 2 - 8, cy - sh / 2 + 6)
      ..quadraticBezierTo(cx, cy - sh / 2 + 16, cx - sw / 2 + 8, cy - sh / 2 + 6)
      ..close();
    canvas.drawPath(gloss, Paint()..color = Colors.white.withOpacity(0.28));

    // Checkmark
    canvas.drawPath(
      Path()
        ..moveTo(cx - 13, cy)
        ..lineTo(cx - 3, cy + 11)
        ..lineTo(cx + 15, cy - 13),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  Path _shieldPath(double cx, double cy, double sw, double sh) {
    return Path()
      ..moveTo(cx, cy - sh / 2)
      ..cubicTo(cx + sw / 2, cy - sh / 2, cx + sw / 2, cy - sh / 6, cx, cy + sh / 2)
      ..cubicTo(cx - sw / 2, cy - sh / 6, cx - sw / 2, cy - sh / 2, cx, cy - sh / 2)
      ..close();
  }

  @override
  bool shouldRepaint(_) => true;
}

// ... (keep all the painter classes: _Petal, PetalPainter, WavePainter,
// ShieldLightPainter, ArcRingPainter, _DotGridPainter, _FloatingShield,
// _SoftCard, _Chip as they were) ...