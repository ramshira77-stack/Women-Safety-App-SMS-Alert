// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:womensafety/user/viewzone.dart';
// import '../login.dart';
// import 'newhome.dart';
// import 'package:intl/intl.dart';
//
//
//
// void main() {
//   runApp( editzone(title: '',));
// }
//
// class editzone extends StatefulWidget {
//   const editzone({super.key, required this.title});
//
//   final String title;
//   @override
//   State<editzone> createState() => _editzoneState();
//
// }
// class _editzoneState extends State<editzone> {
//   _editzoneState(){
//     _send_data();
//   }
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _latitudetextcontroller = TextEditingController();
//   final TextEditingController _longitudetextController = TextEditingController();
//   final TextEditingController _placenametextController = TextEditingController();
//
//
//
//   // Future<void> _selectDate(BuildContext context) async {
//   //   final DateTime today = DateTime.now();
//   //   final DateTime eighteenYearsAgo = DateTime(
//   //     today.year - 18,
//   //     today.month,
//   //     today.day,
//   //   );
//   //
//   //   final DateTime? picked = await showDatePicker(
//   //     context: context,
//   //     initialDate: eighteenYearsAgo, // default to 18 years ago
//   //     firstDate: DateTime(1900),     // earliest possible DOB
//   //     lastDate: eighteenYearsAgo,    // restrict to 18+ only
//   //   );
//   //
//   //   if (picked != null) {
//   //     String formattedDate = DateFormat('yyyy-MM-dd').format(picked);
//   //     setState(() {
//   //       _dobtextController.text = formattedDate;
//   //     });
//   //   }
//   // }
//
//   void _send_data() async{
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String zid = sh.getString('zid').toString();
//     String img = sh.getString('img_url').toString();
//
//     final urls = Uri.parse('$url/zoneedit_get/');
//
//     try {
//       final response = await http.post(urls, body: {
//         'zid': zid
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           String latitude = jsonDecode(response.body)['latitude'].toString();
//           String longitude = jsonDecode(response.body)['longitude'].toString();
//           String place_name = jsonDecode(response.body)['place_name'].toString();
//
//           setState(() {
//             _latitudetextcontroller.text = latitude;
//             _longitudetextController.text = longitude;
//             _placenametextController.text = place_name;
//
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//
//       }
//       else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e){
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//
//
//   Future<void> _sendData() async {
//     String ulatitude = _latitudetextcontroller.text;
//     String ulongitude = _longitudetextController.text;
//     String uplacename = _placenametextController.text;
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? url = sh.getString('url');
//     String? zid = sh.getString('zid');
//
//     if (url == null) {
//       Fluttertoast.showToast(msg: "Server URL not found.");
//       return;
//     }
//
//     final uri = Uri.parse('$url/zoneedit_post/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['zid'] = zid!;
//     request.fields['latitude'] = ulatitude;
//     request.fields['longitude'] = ulongitude;
//     request.fields['place_name'] = uplacename;
//
//
//
//
//     try {
//       var response = await request.send();
//       var respStr = await response.stream.bytesToString();
//       var data = jsonDecode(respStr);
//
//       if (response.statusCode == 200 && data['status'] == 'ok') {
//         Fluttertoast.showToast(msg: "Submitted successfully.");
//
//
//         Navigator.push(context, MaterialPageRoute(
//           builder: (context) =>user_viewzone(title: '',),));
//
//
//       }
//
//       else if (response.statusCode == 200 && data['status'] == 'email') {
//         Fluttertoast.showToast(msg: "Email not available");
//       }
//
//       else if (response.statusCode == 200 && data['status'] == 'phone') {
//         Fluttertoast.showToast(msg: "Phone not available");
//       }
//
//
//       else {
//         Fluttertoast.showToast(msg: "Submission failed.");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Error: $e");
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
//           title: Text(widget.title),
//           centerTitle: true,
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           foregroundColor: Colors.white,
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _latitudetextcontroller,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your latitude',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'latitude is required';
//                     }
//                     return null;
//                   },
//                 ),
//
//
//                 const SizedBox(height: 10),
//
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _longitudetextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your longitude',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'longitude is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _placenametextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your placename',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'placename is required';
//                     }
//                     return null;
//                   },
//                 ),
//
//                 const SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       _sendData();
//                     } else {
//                       Fluttertoast.showToast(msg: "Please fix errors in the form");
//                     }
//                   },
//                   child: const Text("Submit"),
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: const Size.fromHeight(50),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:math' as math;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:womensafety/user/viewzone.dart';
import '../login.dart';
import 'newhome.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: editzone(title: 'Edit Safe Zone'),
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
        border: Border.all(color: const Color(0xFFD1FAE5), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF10B981).withOpacity(0.08),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ─── Gradient Input Field ─────────────────────────────────────────────────────
class _GradientTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool isRequired;

  const _GradientTextField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.validator,
    this.isRequired = true,
  });

  @override
  State<_GradientTextField> createState() => _GradientTextFieldState();
}

class _GradientTextFieldState extends State<_GradientTextField> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (f) => setState(() => _isFocused = f),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                widget.label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF374151),
                ),
              ),
              if (widget.isRequired)
                const Text(
                  ' *',
                  style: TextStyle(color: Color(0xFFEF4444), fontSize: 13),
                ),
            ],
          ),
          const SizedBox(height: 8),
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            decoration: BoxDecoration(
              color: _isFocused ? Colors.white : const Color(0xFFF0FDF4),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _isFocused
                    ? const Color(0xFF10B981)
                    : const Color(0xFFD1FAE5),
                width: _isFocused ? 1.8 : 1.2,
              ),
              boxShadow: _isFocused ? [
                BoxShadow(
                  color: const Color(0xFF10B981).withOpacity(0.1),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ] : [],
            ),
            child: TextFormField(
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF1F2937),
              ),
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: const TextStyle(
                  color: Color(0xFFA7F3D0),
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
                        ? const Color(0xFF10B981)
                        : const Color(0xFF6EE7B7),
                  ),
                ),
              ),
              validator: widget.validator,
            ),
          ),
        ],
      ),
    );
  }
}

class editzone extends StatefulWidget {
  const editzone({super.key, required this.title});

  final String title;
  @override
  State<editzone> createState() => _editzoneState();
}

class _editzoneState extends State<editzone> with TickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _latitudetextcontroller = TextEditingController();
  final TextEditingController _longitudetextController = TextEditingController();
  final TextEditingController _placenametextController = TextEditingController();

  bool _isLoading = false;

  late AnimationController _waveCtrl, _petalCtrl, _entranceCtrl, _pulseCtrl;
  late Animation<double> _entranceFade, _entranceScale, _pulse;
  late Animation<Offset> _entranceSlide;

  final List<_Petal> _petals = [];
  final math.Random _rng = math.Random();

  _editzoneState() {
    _fetchZoneData();
  }

  @override
  void initState() {
    super.initState();
    _waveCtrl = AnimationController(vsync: this,
        duration: const Duration(seconds: 5))..repeat();
    _petalCtrl = AnimationController(vsync: this,
        duration: const Duration(seconds: 8))..repeat();
    _entranceCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 1000));
    _pulseCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 1500))..repeat(reverse: true);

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
    _pulse = Tween<double>(begin: 0.8, end: 1.2).animate(
        CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    _spawnPetals();
    _petalCtrl.addListener(_floatPetals);
    _entranceCtrl.forward();
  }

  void _spawnPetals() {
    final colors = [const Color(0xFFA7F3D0), const Color(0xFF6EE7B7),
      const Color(0xFF34D399), const Color(0xFF10B981), const Color(0xFF059669)];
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
    _pulseCtrl.dispose();
    _latitudetextcontroller.dispose();
    _longitudetextController.dispose();
    _placenametextController.dispose();
    super.dispose();
  }

  Future<void> _fetchZoneData() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String zid = sh.getString('zid').toString();

    final urls = Uri.parse('$url/zoneedit_get/');

    try {
      final response = await http.post(urls, body: {'zid': zid});
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          setState(() {
            _latitudetextcontroller.text = jsonDecode(response.body)['latitude'].toString();
            _longitudetextController.text = jsonDecode(response.body)['longitude'].toString();
            _placenametextController.text = jsonDecode(response.body)['place_name'].toString();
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

  Future<void> _updateZone() async {
    if (!_formKey.currentState!.validate()) {
      Fluttertoast.showToast(msg: "Please fill all required fields");
      return;
    }

    setState(() => _isLoading = true);

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? zid = sh.getString('zid');

    if (url == null) {
      Fluttertoast.showToast(msg: "Server URL not found.");
      setState(() => _isLoading = false);
      return;
    }

    final uri = Uri.parse('$url/zoneedit_post/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['zid'] = zid!;
    request.fields['latitude'] = _latitudetextcontroller.text;
    request.fields['longitude'] = _longitudetextController.text;
    request.fields['place_name'] = _placenametextController.text;

    try {
      var response = await request.send();
      var respStr = await response.stream.bytesToString();
      var data = jsonDecode(respStr);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            title: const Column(
              children: [
                Icon(Icons.check_circle, color: Color(0xFF22C55E), size: 56),
                SizedBox(height: 16),
                Text('Safe Zone Updated!'),
              ],
            ),
            content: const Text(
              'The safe zone has been updated successfully.',
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => user_viewzone(title: '')),
                  );
                },
                child: const Text('View Safe Zones'),
              ),
            ],
          ),
        );
      } else {
        Fluttertoast.showToast(msg: "Update failed.");
        setState(() => _isLoading = false);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: $e");
      setState(() => _isLoading = false);
    }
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
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),

                          // Back button
                          Align(
                            alignment: Alignment.centerLeft,
                            child: GestureDetector(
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
                          ),

                          const SizedBox(height: 10),

                          // Title Section
                          Center(
                            child: Column(
                              children: [
                                AnimatedBuilder(
                                  animation: _pulse,
                                  builder: (_, __) => Container(
                                    width: 90,
                                    height: 90,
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
                                          blurRadius: _pulse.value * 12,
                                          spreadRadius: _pulse.value * 3,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.edit_location_rounded,
                                      size: 45,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ShaderMask(
                                  shaderCallback: (b) => const LinearGradient(
                                    colors: [Color(0xFF059669), Color(0xFF10B981)],
                                  ).createShader(b),
                                  child: const Text(
                                    'Edit Safe Zone',
                                    style: TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  "Update safe zone information",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Form Card
                          _SoftCard(
                            child: Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  // Info Banner
                                  Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          const Color(0xFFD1FAE5),
                                          const Color(0xFFA7F3D0),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Icon(
                                            Icons.shield_rounded,
                                            size: 20,
                                            color: Color(0xFF10B981),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        const Expanded(
                                          child: Text(
                                            'Update the location details for this safe zone.',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF065F46),
                                              height: 1.4,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  // Place Name Field
                                  _GradientTextField(
                                    controller: _placenametextController,
                                    label: 'Place Name',
                                    hint: 'Enter location name',
                                    icon: Icons.place_rounded,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Place name is required';
                                      }
                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 24),

                                  // Location Section Title
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [Color(0xFF10B981), Color(0xFF059669)],
                                          ),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: const Icon(
                                          Icons.gps_fixed,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      const Text(
                                        'Location Coordinates',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF059669),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),

                                  // Latitude Field
                                  _GradientTextField(
                                    controller: _latitudetextcontroller,
                                    label: 'Latitude',
                                    hint: 'e.g., 9.9312',
                                    icon: Icons.gps_fixed,
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Latitude is required';
                                      }
                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 16),

                                  // Longitude Field
                                  _GradientTextField(
                                    controller: _longitudetextController,
                                    label: 'Longitude',
                                    hint: 'e.g., 76.2673',
                                    icon: Icons.gps_fixed,
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Longitude is required';
                                      }
                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 20),

                                  // Helper Text
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFEF9E3),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: const Color(0xFFFDE68A),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.help_outline_rounded,
                                          size: 16,
                                          color: Color(0xFFD97706),
                                        ),
                                        const SizedBox(width: 10),
                                        const Expanded(
                                          child: Text(
                                            'You can get coordinates from Google Maps by tapping and holding on a location',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Color(0xFF92400E),
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 32),

                                  // Update Button
                                  SizedBox(
                                    width: double.infinity,
                                    height: 56,
                                    child: ElevatedButton(
                                      onPressed: _isLoading ? null : _updateZone,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF10B981),
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        elevation: 5,
                                        shadowColor: const Color(0xFF10B981).withOpacity(0.4),
                                      ),
                                      child: _isLoading
                                          ? const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2.5,
                                        ),
                                      )
                                          : const Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.save_rounded, size: 20),
                                          SizedBox(width: 10),
                                          Text(
                                            'Update Safe Zone',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Footer
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            child: const Text(
                              'Keep safe zones updated for better protection',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF6EE7B7),
                                fontWeight: FontWeight.w500,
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
      ),
    );
  }
}