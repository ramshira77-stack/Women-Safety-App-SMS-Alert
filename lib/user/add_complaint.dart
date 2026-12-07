import 'dart:math' as math;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:womensafety/user/view_reply.dart';
import 'newhome.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: add_complaint(title: 'File a Complaint'),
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

    drawWave(0.70, const Color(0xFFBBDEFB).withOpacity(0.65));
    drawWave(0.78, const Color(0xFFBBDEFB).withOpacity(0.50));
    drawWave(0.86, const Color(0xFFBBDEFB).withOpacity(0.38));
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
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.94),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFBBDEFB), width: 1.2),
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

// ─── Gradient Input Field ─────────────────────────────────────────────────────
class _GradientTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final int? maxLines;
  final String? Function(String?)? validator;

  const _GradientTextField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.maxLines = 1,
    this.validator,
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
              const Text(
                ' *',
                style: TextStyle(color: Color(0xFF3B82F6), fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 8),
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            decoration: BoxDecoration(
              color: Colors.white, // Changed from Color(0xFFFEF2F2) to white
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _isFocused
                    ? const Color(0xFF3B82F6)
                    : const Color(0xFFBBDEFB),
                width: _isFocused ? 1.8 : 1.2,
              ),
              boxShadow: _isFocused ? [
                BoxShadow(
                  color: const Color(0xFF3B82F6).withOpacity(0.1),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ] : [],
            ),
            child: TextFormField(
              controller: widget.controller,
              maxLines: widget.maxLines,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF1F2937), // Black/dark text color
              ),
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: const TextStyle(
                  color: Color(0xFFBBDEFB),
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
                        ? const Color(0xFF3B82F6)
                        : const Color(0xFFBBDEFB),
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

class add_complaint extends StatefulWidget {
  const add_complaint({super.key, required this.title});

  final String title;
  @override
  State<add_complaint> createState() => _add_complaintState();
}

class _add_complaintState extends State<add_complaint> with TickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _complainttextcontroller = TextEditingController();

  bool _isLoading = false;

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
    final colors = [const Color(0xFFFFFFFF), const Color(0xFFFFFFFF),
      const Color(0xFFFFFFFF), const Color(0xFFFFFFFF), const Color(0xFFFFFFFF)];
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
    _complainttextcontroller.dispose();
    super.dispose();
  }

  Future<void> _sendData() async {
    if (!_formKey.currentState!.validate()) {
      Fluttertoast.showToast(msg: "Please fill all required fields");
      return;
    }

    setState(() => _isLoading = true);

    String ucomp = _complainttextcontroller.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? lid = sh.getString('lid');

    if (url == null) {
      Fluttertoast.showToast(msg: "Server URL not found.");
      setState(() => _isLoading = false);
      return;
    }

    final uri = Uri.parse('$url/add_complaint/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['lid'] = lid!;
    request.fields['complaint'] = ucomp;

    try {
      var response = await request.send();
      var respStr = await response.stream.bytesToString();
      var data = jsonDecode(respStr);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        // Show success dialog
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
                Text('Complaint Filed!'),
              ],
            ),
            content: const Text(
              'Your complaint has been submitted successfully. You will receive a reply shortly.',
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const userview_reply(title: '')),
                  );
                },
                child: const Text('View Replies'),
              ),
            ],
          ),
        );
      } else {
        Fluttertoast.showToast(msg: "Submission failed. Please try again.");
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
              colors: [Color(0xFFFFFFFF), Color(0xFFFFFFFF), Color(0xFFFFFFFF)],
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
                                        colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
                                      ),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF3B82F6).withOpacity(0.4),
                                          blurRadius: _pulse.value * 12,
                                          spreadRadius: _pulse.value * 3,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.feedback_rounded,
                                      size: 45,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ShaderMask(
                                  shaderCallback: (b) => const LinearGradient(
                                    colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
                                  ).createShader(b),
                                  child: const Text(
                                    'File a Complaint',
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
                                  "We're here to help you",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 28),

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
                                          const Color(0xFFBBDEFB),
                                          const Color(0xFFBBDEFB),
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
                                            color: Color(0xFF3B82F6),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        const Expanded(
                                          child: Text(
                                            'Your complaint will be reviewed by our team. You will receive a response soon',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF1E40AF),
                                              height: 1.4,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  // Complaint Field
                                  _GradientTextField(
                                    controller: _complainttextcontroller,
                                    label: 'Complaint Details',
                                    hint: 'Please describe your complaint in detail...',
                                    icon: Icons.edit_note_rounded,
                                    maxLines: 6,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Complaint is required';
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
                                      valueListenable: _complainttextcontroller,
                                      builder: (context, TextEditingValue value, __) {
                                        return Text(
                                          '${value.text.length} characters',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: value.text.length < 10
                                                ? const Color(0xFF3B82F6)
                                                : const Color(0xFF94A3B8),
                                          ),
                                        );
                                      },
                                    ),
                                  ),

                                  const SizedBox(height: 32),

                                  // Tips Section
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: const Color(0xFFBBDEFB),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Icon(
                                          Icons.lightbulb_outline_rounded,
                                          size: 18,
                                          color: Color(0xFFBBDEFB),
                                        ),
                                        const SizedBox(width: 10),
                                        const Expanded(
                                          child: Text(
                                            'Tips for filing a complaint:',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF3B82F6),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 28),
                                    child: Column(
                                      children: [
                                        _buildTipItem('Be specific about the incident'),
                                        _buildTipItem('Include dates and locations if applicable'),
                                        _buildTipItem('Provide any supporting information'),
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
                                        backgroundColor: const Color(0xFF3B82F6),
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        elevation: 5,
                                        shadowColor: const Color(0xFF3B82F6).withOpacity(0.4),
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
                                            'Submit Complaint',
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
                              'We take every complaint seriously • Stay safe',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFFBBDEFB),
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

  Widget _buildTipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 4, color: Color(0xFF3B82F6)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              tip,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF3B82F6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}