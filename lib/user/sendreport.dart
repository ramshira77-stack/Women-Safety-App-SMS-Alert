// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:video_player/video_player.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:womensafety/user/viewsendreport.dart';
//
// import 'newhome.dart';
// void main() {
//   runApp( usersendreport(title: '',));
// }
//
// class usersendreport extends StatefulWidget {
//   const usersendreport({super.key, required this.title});
//
//   final String title;
//   @override
//   State<usersendreport> createState() => _usersendreportState();
//
// }
// class _usersendreportState extends State<usersendreport> {
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _reporttextController = TextEditingController();
//   final TextEditingController _latitudetextController = TextEditingController();
//   final TextEditingController _longitudetextController = TextEditingController();
//
//
//   File? _selectedVideo;
//   VideoPlayerController? _videoController;
//
//   Future<void> _pickVideo() async {
//     final result = await FilePicker.platform.pickFiles(type: FileType.video);
//     if (result != null && result.files.single.path != null) {
//       setState(() => _selectedVideo = File(result.files.single.path!));
//
//       _videoController = VideoPlayerController.file(_selectedVideo!)
//         ..initialize().then((_) {
//           setState(() {});
//           _videoController!.pause();
//         });
//       Fluttertoast.showToast(msg: "Video selected successfully");
//     } else {
//       Fluttertoast.showToast(msg: "No video selected");
//     }
//   }
//   @override
//   void dispose() {
//     _videoController?.dispose();
//     super.dispose();
//   }
//
//
//   Future<void> _sendData() async {
//
//     if (_selectedVideo == null) {
//       Fluttertoast.showToast(msg: "Please select a video resume");
//       return;
//     }
//     String report = _reporttextController.text;
//     String latitude = _latitudetextController.text;
//     String longitude = _longitudetextController.text;
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? url = sh.getString('url');
//     String? lid = sh.getString('lid');
//     String? pid = sh.getString('pid');
//
//     if (url == null) {
//       Fluttertoast.showToast(msg: "Server URL not found.");
//       return;
//     }
//
//     final uri = Uri.parse('$url/userreport_post/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['report'] = report;
//     request.fields['latitude'] = latitude;
//     request.fields['longitude'] = longitude;
//     request.fields['lid'] = lid!;
//     request.fields['pid'] = pid!;
//
//
//     if (_selectedVideo != null) {
//       request.files.add(await http.MultipartFile.fromPath('file', _selectedVideo!.path));
//     }
//
//     try {
//       var response = await request.send();
//       var respStr = await response.stream.bytesToString();
//       var data = jsonDecode(respStr);
//
//       if (response.statusCode == 200 && data['status'] == 'ok') {
//         Fluttertoast.showToast(msg: "Submitted successfully.");
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const userviewsendreport(title: '')),
//         );
//       } else {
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
//
//                 TextFormField(
//                   controller: _reporttextController,
//                   maxLines: 3,
//
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your report',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'report is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _latitudetextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your latitude',
//                     border: OutlineInputBorder(),
//                   ),
//
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'latitude is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _longitudetextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your longitude',
//                     border: OutlineInputBorder(),
//                   ),
//
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'longitude is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 ElevatedButton.icon(
//                   onPressed: _pickVideo,
//                   icon: const Icon(Icons.video_file),
//                   label: const Text("Upload Video"),
//                 ),
//                 if (_selectedVideo != null &&
//                     _videoController != null &&
//                     _videoController!.value.isInitialized)
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10),
//                     child: AspectRatio(
//                       aspectRatio: _videoController!.value.aspectRatio,
//                       child: VideoPlayer(_videoController!),
//                     ),
//                   ),
//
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
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:file_picker/file_picker.dart';
import 'package:womensafety/user/viewsendreport.dart';
import 'newhome.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: usersendreport(title: 'Send Report'),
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
    final p = Paint()..color = const Color(0xFFEF4444).withOpacity(0.055);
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
        border: Border.all(color: const Color(0xFFFEE2E2), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFEF4444).withOpacity(0.08),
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
  final int? maxLines;

  const _GradientTextField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.validator,
    this.isRequired = true,
    this.maxLines = 1,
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
              color: _isFocused ? Colors.white : const Color(0xFFFEF2F2),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _isFocused
                    ? const Color(0xFFEF4444)
                    : const Color(0xFFFEE2E2),
                width: _isFocused ? 1.8 : 1.2,
              ),
              boxShadow: _isFocused ? [
                BoxShadow(
                  color: const Color(0xFFEF4444).withOpacity(0.1),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ] : [],
            ),
            child: TextFormField(
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              maxLines: widget.maxLines,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF1F2937),
              ),
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: const TextStyle(
                  color: Color(0xFFFCA5A5),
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
                        ? const Color(0xFFEF4444)
                        : const Color(0xFFFCA5A5),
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

class usersendreport extends StatefulWidget {
  const usersendreport({super.key, required this.title});

  final String title;
  @override
  State<usersendreport> createState() => _usersendreportState();
}

class _usersendreportState extends State<usersendreport> with TickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _reporttextController = TextEditingController();
  final TextEditingController _latitudetextController = TextEditingController();
  final TextEditingController _longitudetextController = TextEditingController();

  File? _selectedVideo;
  VideoPlayerController? _videoController;
  bool _isLoading = false;
  bool _isVideoPlaying = false;

  late AnimationController _waveCtrl, _petalCtrl, _entranceCtrl, _pulseCtrl;
  late Animation<double> _entranceFade, _entranceScale, _pulse;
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
    final colors = [const Color(0xFFFECACA), const Color(0xFFFCA5A5),
      const Color(0xFFF87171), const Color(0xFFFEE2E2), const Color(0xFFFECDD3)];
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
    _reporttextController.dispose();
    _latitudetextController.dispose();
    _longitudetextController.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  Future<void> _pickVideo() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.video);
    if (result != null && result.files.single.path != null) {
      setState(() {
        _selectedVideo = File(result.files.single.path!);
        _isVideoPlaying = false;
      });

      _videoController = VideoPlayerController.file(_selectedVideo!)
        ..initialize().then((_) {
          setState(() {});
          _videoController!.pause();
        });
      Fluttertoast.showToast(msg: "Video selected successfully");
    } else {
      Fluttertoast.showToast(msg: "No video selected");
    }
  }

  void _toggleVideoPlay() {
    if (_videoController != null && _videoController!.value.isInitialized) {
      setState(() {
        if (_videoController!.value.isPlaying) {
          _videoController!.pause();
          _isVideoPlaying = false;
        } else {
          _videoController!.play();
          _isVideoPlaying = true;
        }
      });
    }
  }

  Future<void> _sendData() async {
    if (_selectedVideo == null) {
      Fluttertoast.showToast(msg: "Please select a video");
      return;
    }

    if (!_formKey.currentState!.validate()) {
      Fluttertoast.showToast(msg: "Please fill all required fields");
      return;
    }

    setState(() => _isLoading = true);

    String report = _reporttextController.text;
    String latitude = _latitudetextController.text;
    String longitude = _longitudetextController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? lid = sh.getString('lid');
    String? pid = sh.getString('pid');

    if (url == null) {
      Fluttertoast.showToast(msg: "Server URL not found.");
      setState(() => _isLoading = false);
      return;
    }

    final uri = Uri.parse('$url/userreport_post/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['report'] = report;
    request.fields['latitude'] = latitude;
    request.fields['longitude'] = longitude;
    request.fields['lid'] = lid!;
    request.fields['pid'] = pid!;

    if (_selectedVideo != null) {
      request.files.add(await http.MultipartFile.fromPath('file', _selectedVideo!.path));
    }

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
                Text('Report Sent!'),
              ],
            ),
            content: const Text(
              'Your report has been submitted successfully. You will receive a response shortly.',
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const userviewsendreport(title: '')),
                  );
                },
                child: const Text('View Reports'),
              ),
            ],
          ),
        );
      } else {
        Fluttertoast.showToast(msg: "Submission failed.");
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
                                      color: const Color(0xFFEF4444).withOpacity(0.1),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.arrow_back_ios_new,
                                    size: 18, color: Color(0xFFEF4444)),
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
                                        colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                                      ),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFFEF4444).withOpacity(0.4),
                                          blurRadius: _pulse.value * 12,
                                          spreadRadius: _pulse.value * 3,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.report_rounded,
                                      size: 45,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ShaderMask(
                                  shaderCallback: (b) => const LinearGradient(
                                    colors: [Color(0xFFDC2626), Color(0xFFEF4444)],
                                  ).createShader(b),
                                  child: const Text(
                                    'Send Report',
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
                                  "Report incidents with video evidence",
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
                                          const Color(0xFFFEF2F2),
                                          const Color(0xFFFEE2E2),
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
                                            Icons.info_outline_rounded,
                                            size: 20,
                                            color: Color(0xFFEF4444),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        const Expanded(
                                          child: Text(
                                            'Your report will be reviewed by authorities. Video evidence helps in faster resolution.',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF991B1B),
                                              height: 1.4,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  // Report Field
                                  _GradientTextField(
                                    controller: _reporttextController,
                                    label: 'Report Details',
                                    hint: 'Describe what happened...',
                                    icon: Icons.edit_note_rounded,
                                    maxLines: 5,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Report details are required';
                                      }
                                      if (value.trim().length < 10) {
                                        return 'Please provide more details (min 10 characters)';
                                      }
                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 8),

                                  // Character counter
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ValueListenableBuilder(
                                      valueListenable: _reporttextController,
                                      builder: (context, TextEditingValue value, __) {
                                        return Text(
                                          '${value.text.length} characters',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: value.text.length < 10
                                                ? const Color(0xFFEF4444)
                                                : const Color(0xFF94A3B8),
                                          ),
                                        );
                                      },
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  // Location Section Title
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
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
                                          color: Color(0xFFDC2626),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),

                                  // Latitude Field
                                  _GradientTextField(
                                    controller: _latitudetextController,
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

                                  // Helper Text for Coordinates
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

                                  const SizedBox(height: 24),

                                  // Video Upload Section
                                  const Row(
                                    children: [
                                      Icon(Icons.video_library_rounded, size: 20, color: Color(0xFFEF4444)),
                                      SizedBox(width: 8),
                                      Text(
                                        'Video Evidence',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFEF4444),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),

                                  GestureDetector(
                                    onTap: _pickVideo,
                                    child: Container(
                                      height: 120,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFEF2F2),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: const Color(0xFFFEE2E2),
                                          width: 2,
                                          style: BorderStyle.solid,
                                        ),
                                      ),
                                      child: _selectedVideo == null
                                          ? Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.cloud_upload_rounded,
                                            size: 40,
                                            color: const Color(0xFFFCA5A5),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            'Tap to upload video',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: const Color(0xFFF87171),
                                            ),
                                          ),
                                          Text(
                                            'MP4, MOV, AVI supported',
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: const Color(0xFFFCA5A5),
                                            ),
                                          ),
                                        ],
                                      )
                                          : Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(16),
                                            child: _videoController != null &&
                                                _videoController!.value.isInitialized
                                                ? AspectRatio(
                                              aspectRatio: _videoController!.value.aspectRatio,
                                              child: VideoPlayer(_videoController!),
                                            )
                                                : Container(
                                              color: Colors.black12,
                                              child: const Center(
                                                child: Text('Loading video...'),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 8,
                                            right: 8,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.black54,
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: IconButton(
                                                icon: Icon(
                                                  _isVideoPlaying
                                                      ? Icons.pause_rounded
                                                      : Icons.play_arrow_rounded,
                                                  color: Colors.white,
                                                  size: 20,
                                                ),
                                                onPressed: _toggleVideoPlay,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 16),

                                  if (_selectedVideo != null)
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFEF2F2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.video_file_rounded,
                                            size: 16,
                                            color: Color(0xFFEF4444),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              _selectedVideo!.path.split('/').last,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF1F2937),
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                _selectedVideo = null;
                                                _videoController?.dispose();
                                                _videoController = null;
                                                _isVideoPlaying = false;
                                              });
                                            },
                                            child: const Icon(
                                              Icons.close_rounded,
                                              size: 16,
                                              color: Color(0xFF9CA3AF),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                  const SizedBox(height: 32),

                                  // Submit Button
                                  SizedBox(
                                    width: double.infinity,
                                    height: 56,
                                    child: ElevatedButton(
                                      onPressed: _isLoading ? null : _sendData,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFFEF4444),
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        elevation: 5,
                                        shadowColor: const Color(0xFFEF4444).withOpacity(0.4),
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
                                          Icon(Icons.send_rounded, size: 20),
                                          SizedBox(width: 10),
                                          Text(
                                            'Submit Report',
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
                              'Your safety is our priority • Report incidents immediately',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFFFCA5A5),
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