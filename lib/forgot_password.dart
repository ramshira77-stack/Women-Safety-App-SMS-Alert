//
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
//
// import 'login.dart';
// import 'main.dart';
//
// void main() {
//   runApp(const MaterialApp(
//     home: forgot_password(title: 'Login'),
//     debugShowCheckedModeBanner: true,
//
//   ));
// }
//
// class forgot_password extends StatefulWidget {
//   const forgot_password({super.key, required this.title});
//   final String title;
//
//   @override
//   State<forgot_password> createState() => _forgot_passwordState();
// }
//
// class _forgot_passwordState extends State<forgot_password> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _emailController = TextEditingController();
//   bool _isLoading = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const login(title: '')),
//         );
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xFFEFF3FF),
//         body: SingleChildScrollView(
//           child: Column(
//             children: [
//               // Top banner
//               Stack(
//                 children: [
//                   Container(
//                     height: 180,
//                     decoration: const BoxDecoration(
//                       color: Color(0xFF45A005),
//                       borderRadius: BorderRadius.only(bottomLeft: Radius.circular(80)),
//                     ),
//                   ),
//                   const Positioned(
//                     top: 100,
//                     left: 20,
//                     child: Text(
//                       'forgot password?',
//                       style: TextStyle(
//                         fontSize: 32,
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 40),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 24.0),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     children: [
//                       // Email Field
//                       TextFormField(
//                         controller: _emailController,
//                         keyboardType: TextInputType.emailAddress,
//                         decoration: InputDecoration(
//                           labelText: "Email",
//                           hintText: "Enter your email",
//                           prefixIcon: const Icon(Icons.email),
//                           filled: true,
//                           fillColor: Colors.white,
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                             borderSide: BorderSide.none,
//                           ),
//                         ),
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Email is required';
//                           }
//                           if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
//                             return 'Enter a valid email';
//                           }
//                           return null;
//                         },
//                       ),
//                       const SizedBox(height: 20),
//
//                       // Password Field
//
//
//                       // Forgot Password
//
//                       const SizedBox(height: 20),
//
//                       // Login Button
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: _isLoading ? null : _sendData,
//                           style: ElevatedButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             backgroundColor: Colors.orange[300],
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: _isLoading
//                               ? const CircularProgressIndicator(color: Colors.white)
//                               : const Text("Submit", style: TextStyle(fontSize: 16)),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//
//                       // Divider
//
//                       // Signup Buttons
//
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _sendData() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     setState(() => _isLoading = true);
//
//     String email = _emailController.text.trim();
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//
//     final urls = Uri.parse('$url/android_forget_password_post/');
//     try {
//       final response = await http.post(urls, body: {
//         'email': email,
//       });
//       setState(() => _isLoading = false);
//
//       if (response.statusCode == 200) {
//         var body = jsonDecode(response.body);
//         String status = body['status'];
//         if (status == 'ok') {
//
//
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (context) => login(title: '')));
//             Fluttertoast.showToast(msg: 'Password sent to you mail');
//
//         }
//         else {
//           _showSnackBar('Invalid email or password');
//         }
//       } else {
//         _showSnackBar('Network Error');
//       }
//     } catch (e) {
//       setState(() => _isLoading = false);
//       _showSnackBar('Error: $e');
//     }
//   }
//
//   void _showSnackBar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message), backgroundColor: Colors.red),
//     );
//   }
// }


import 'dart:math' as math;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'login.dart';
import 'main.dart';

void main() {
  runApp(const MaterialApp(
    home: forgot_password(title: 'Forgot Password'),
    debugShowCheckedModeBanner: false,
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
        color: Colors.white.withOpacity(0.92),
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

class forgot_password extends StatefulWidget {
  const forgot_password({super.key, required this.title});
  final String title;

  @override
  State<forgot_password> createState() => _forgot_passwordState();
}

class _forgot_passwordState extends State<forgot_password> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;
  bool _isEmailFocused = false;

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
    _waveCtrl.dispose();
    _pulseCtrl.dispose();
    _petalCtrl.dispose();
    _entranceCtrl.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const login(title: '')),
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
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: Column(
                        children: [
                          const SizedBox(height: 40),

                          // Back button
                          Align(
                            alignment: Alignment.centerLeft,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => const login(title: '')),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFFD946EF).withOpacity(0.1),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.arrow_back_ios_new,
                                    size: 18, color: Color(0xFFD946EF)),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Icon and Title
                          Center(
                            child: Column(
                              children: [
                                Container(
                                  width: 90,
                                  height: 90,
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
                                        blurRadius: 30,
                                        spreadRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.lock_reset_rounded,
                                    size: 48,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                ShaderMask(
                                  shaderCallback: (b) => const LinearGradient(
                                    colors: [Color(0xFF9333EA), Color(0xFFD946EF)],
                                  ).createShader(b),
                                  child: const Text(
                                    'Forgot Password?',
                                    style: TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: -0.8,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                const Text(
                                  "Don't worry! Enter your email address\nand we'll send you a reset link",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF64748B),
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 48),

                          // Form Card
                          _SoftCard(
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Email Field Label
                                  const Text(
                                    'Email Address',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF374151),
                                    ),
                                  ),
                                  const SizedBox(height: 10),

                                  // Email Field
                                  Focus(
                                    onFocusChange: (f) => setState(() => _isEmailFocused = f),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 220),
                                      decoration: BoxDecoration(
                                        color: _isEmailFocused ? Colors.white : const Color(0xFFFAF5FF),
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                          color: _isEmailFocused
                                              ? const Color(0xFFD946EF)
                                              : const Color(0xFFE9D5FF),
                                          width: _isEmailFocused ? 1.8 : 1.2,
                                        ),
                                        boxShadow: _isEmailFocused ? [
                                          BoxShadow(
                                            color: const Color(0xFFD946EF).withOpacity(0.1),
                                            blurRadius: 12,
                                            spreadRadius: 1,
                                          ),
                                        ] : [],
                                      ),
                                      child: TextFormField(
                                        controller: _emailController,
                                        keyboardType: TextInputType.emailAddress,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Color(0xFF1F2937),
                                        ),
                                        decoration: InputDecoration(
                                          hintText: 'your@email.com',
                                          hintStyle: const TextStyle(
                                            color: Color(0xFFD8B4FE),
                                            fontSize: 15,
                                          ),
                                          border: InputBorder.none,
                                          contentPadding: const EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 16,
                                          ),
                                          prefixIcon: Padding(
                                            padding: const EdgeInsets.all(12),
                                            child: Icon(
                                              Icons.email_outlined,
                                              size: 22,
                                              color: _isEmailFocused
                                                  ? const Color(0xFFD946EF)
                                                  : const Color(0xFFC084FC),
                                            ),
                                          ),
                                        ),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return 'Email is required';
                                          }
                                          if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                                            return 'Enter a valid email';
                                          }
                                          return null;
                                        },
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  // Helper text
                                  Row(
                                    children: [
                                      Icon(Icons.info_outline_rounded,
                                          size: 12, color: const Color(0xFFC084FC)),
                                      const SizedBox(width: 6),
                                      const Text(
                                        'We\'ll send a password reset link to this email',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFFA78BFA),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 32),

                                  // Submit Button
                                  AnimatedBuilder(
                                    animation: _pulse,
                                    builder: (_, __) => GestureDetector(
                                      onTap: _isLoading ? null : _sendData,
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
                                              Icon(Icons.send_rounded,
                                                  size: 20, color: Colors.white),
                                              SizedBox(width: 10),
                                              Text(
                                                'Send Reset Link',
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

                                  const SizedBox(height: 28),

                                  // Back to Login Link
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text(
                                        "Remember your password? ",
                                        style: TextStyle(
                                          color: Color(0xFF64748B),
                                          fontSize: 14,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => const login(title: ''),
                                            ),
                                          );
                                        },
                                        child: const Text(
                                          "Sign In",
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
                          ),

                          const SizedBox(height: 32),

                          // Footer
                          const Text(
                            'Secure password recovery system',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFFC084FC),
                              fontStyle: FontStyle.italic,
                            ),
                          ),

                          const SizedBox(height: 28),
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

  void _sendData() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    String email = _emailController.text.trim();

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();

    final urls = Uri.parse('$url/android_forget_password_post/');
    try {
      final response = await http.post(urls, body: {
        'email': email,
      });

      if (response.statusCode == 200) {
        var body = jsonDecode(response.body);
        String status = body['status'];
        if (status == 'ok') {
          // Show success dialog
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              title: const Column(
                children: [
                  Icon(Icons.check_circle, color: Color(0xFF22C55E), size: 56),
                  SizedBox(height: 16),
                  Text('Email Sent!'),
                ],
              ),
              content: const Text(
                'Password reset link has been sent to your email address.',
                textAlign: TextAlign.center,
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const login(title: '')),
                    );
                  },
                  child: const Text('Back to Login'),
                ),
              ],
            ),
          );
          Fluttertoast.showToast(msg: 'Password reset link sent to your email');
        } else {
          _showSnackBar('Email not found');
        }
      } else {
        _showSnackBar('Network Error');
      }
    } catch (e) {
      _showSnackBar('Error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline_rounded, color: Colors.white, size: 18),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: const Color(0xFF9333EA),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
