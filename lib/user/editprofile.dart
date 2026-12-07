// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:womensafety/user/viewprofile.dart';
// import '../login.dart';
// import 'newhome.dart';
// import 'package:intl/intl.dart';
//
//
//
// void main() {
//   runApp( editprofile(title: '',));
// }
//
// class editprofile extends StatefulWidget {
//   const editprofile({super.key, required this.title});
//
//   final String title;
//   @override
//   State<editprofile> createState() => _editprofileState();
//
// }
// class _editprofileState extends State<editprofile> {
//   _editprofileState(){
//     _send_data();
//   }
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _nametextController = TextEditingController();
//   final TextEditingController _emailtextController = TextEditingController();
//   final TextEditingController _phonenotextController = TextEditingController();
//   final TextEditingController _dobtextController = TextEditingController();
//   final TextEditingController _placetextController = TextEditingController();
//   final TextEditingController _posttextController = TextEditingController();
//   final TextEditingController _gendertextController= TextEditingController();
//   final TextEditingController _citytextController= TextEditingController();
//   final TextEditingController _statetextController= TextEditingController();
//   final TextEditingController _districtcontroller = TextEditingController();
//   final TextEditingController _pincodetextController= TextEditingController();
//   final TextEditingController _latitudetextController= TextEditingController();
//   final TextEditingController _longitudetextController= TextEditingController();
//
//   File? _selectedImage;
//   Future<void> _chooseImage() async {
//     final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = File(pickedFile.path);
//       });
//     }
//     else {
//       Fluttertoast.showToast(msg: "No image selected");
//     }
//   }
//   String image_="";
//
//   void _send_data() async{
//
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//     String img = sh.getString('img_url').toString();
//
//     final urls = Uri.parse('$url/userviewprofile_post/');
//     try {
//       final response = await http.post(urls, body: {
//         'lid':lid
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//           String name=jsonDecode(response.body)['name'];
//           String dob=jsonDecode(response.body)['dob'];
//           String gender=jsonDecode(response.body)['gender'];
//           String email=jsonDecode(response.body)['email'];
//           String phone=jsonDecode(response.body)['phone'];
//           String place=jsonDecode(response.body)['place'];
//           String city=jsonDecode(response.body)['city'];
//           String state=jsonDecode(response.body)['state'];
//           String post=jsonDecode(response.body)['post'];
//           String pincode=jsonDecode(response.body)['pincode'];
//           String district=jsonDecode(response.body)['district'];
//           String image=img+jsonDecode(response.body)['image'];
//           String latitude=jsonDecode(response.body)['latitude'];
//           String longitude=jsonDecode(response.body)['longitude'];
//
//
//           setState(() {
//
//             _nametextController.text= name;
//             _dobtextController.text= dob;
//             _gendertextController.text= gender;
//             _emailtextController.text= email;
//             _phonenotextController.text= phone;
//             _placetextController.text= place;
//             _posttextController.text= post;
//             _pincodetextController.text= pincode;
//             _citytextController.text= city;
//             _statetextController.text= state;
//             _districtcontroller.text= district;
//             _latitudetextController.text= latitude;
//             _longitudetextController.text= longitude;
//             image_= image;
//           });
//
//
//
//
//
//         }else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       }
//       else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     }
//     catch (e){
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//
//   Future<void> _selectDate(BuildContext context) async {
//     final DateTime today = DateTime.now();
//     final DateTime eighteenYearsAgo = DateTime(
//       today.year - 18,
//       today.month,
//       today.day,
//     );
//
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: eighteenYearsAgo, // default to 18 years ago
//       firstDate: DateTime(1900),     // earliest possible DOB
//       lastDate: eighteenYearsAgo,    // restrict to 18+ only
//     );
//
//     if (picked != null) {
//       String formattedDate = DateFormat('yyyy-MM-dd').format(picked);
//       setState(() {
//         _dobtextController.text = formattedDate;
//       });
//     }
//   }
//
//
//
//   Future<void> _sendData() async {
//     String uname = _nametextController.text;
//     String uemail = _emailtextController.text;
//     String uphone = _phonenotextController.text;
//     String udob = _dobtextController.text;
//     String uplace = _placetextController.text;
//     String upost = _posttextController.text;
//     String ugender = _gendertextController.text;
//     String ucity = _citytextController.text;
//     String ustate = _statetextController.text;
//     String upincode= _pincodetextController.text;
//     String udistrict = _districtcontroller.text;
//     String ulatitude = _latitudetextController.text;
//     String ulongitude = _longitudetextController.text;
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? url = sh.getString('url');
//     String? lid = sh.getString('lid');
//
//     if (url == null) {
//       Fluttertoast.showToast(msg: "Server URL not found.");
//       return;
//     }
//
//     final uri = Uri.parse('$url/useredit_profile_post/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['lid'] = lid!;
//     request.fields['name'] = uname;
//     request.fields['email'] = uemail;
//     request.fields['phone'] = uphone;
//     request.fields['dob'] = udob;
//     request.fields['place'] = uplace;
//     request.fields['post'] = upost;
//     request.fields['gender'] = ugender;
//     request.fields['district'] = udistrict;
//     request.fields['city'] = ucity;
//     request.fields['state'] = ustate;
//     request.fields['pincode'] = upincode;
//     request.fields['latitude'] = ulatitude;
//     request.fields['longitude'] = ulongitude;
//
//     if (_selectedImage != null) {
//       request.files.add(await http.MultipartFile.fromPath('photo', _selectedImage!.path));
//     }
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
//           builder: (context) =>ViewProfilePage(title: '',),));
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
//                 _selectedImage != null
//                     ? Image.file(_selectedImage!, height: 150)
//                     : Image(image: NetworkImage(image_),height: 80,width: 120,),
//                 const SizedBox(height: 10),
//                 ElevatedButton(
//                   onPressed: _chooseImage,
//                   child: const Text("Choose Image"),
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _nametextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Name',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Name is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                     controller: _dobtextController,
//                     decoration: const InputDecoration(
//                       labelText: 'Enter Your dob',
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return 'dob is required';
//                       }
//                       return null;
//
//                     },
//
//                     onTap: () => _selectDate(context)
//
//                 ),
//
//                 const SizedBox(height: 10),
//                 TextFormField(
//                   controller: _emailtextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Email',
//                     border: OutlineInputBorder(),
//                   ),
//                   keyboardType: TextInputType.emailAddress,
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Email is required';
//                     }
//                     if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
//                       return 'Enter a valid email';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 10),
//                 TextFormField(
//                   controller: _phonenotextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Phone Number',
//                     border: OutlineInputBorder(),
//                   ),
//                   keyboardType: TextInputType.phone,
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Phone number is required';
//                     }
//                     if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
//                       return 'Enter a valid 10-digit phone number';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _gendertextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your gender',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'gender is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _placetextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your place',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'place is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _posttextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your post',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'post is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _citytextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your city',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'city is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _districtcontroller,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your district',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'district is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _statetextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your state',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'state is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _pincodetextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your pincode',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'pincode is required';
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
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'longitude is required';
//                     }
//                     return null;
//                   },
//                 ),
//
//
//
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
import 'package:womensafety/user/viewprofile.dart';
import '../login.dart';
import 'newhome.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: editprofile(title: 'Edit Profile'),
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

// ─── Gradient Input Field ─────────────────────────────────────────────────────
class _GradientTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool isRequired;
  final bool readOnly;
  final VoidCallback? onTap;
  final int? maxLines;

  const _GradientTextField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.validator,
    this.isRequired = true,
    this.readOnly = false,
    this.onTap,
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
              keyboardType: widget.keyboardType,
              readOnly: widget.readOnly,
              onTap: widget.onTap,
              maxLines: widget.maxLines,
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
              ),
              validator: widget.validator,
            ),
          ),
        ],
      ),
    );
  }
}

class editprofile extends StatefulWidget {
  const editprofile({super.key, required this.title});

  final String title;
  @override
  State<editprofile> createState() => _editprofileState();
}

class _editprofileState extends State<editprofile> with TickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nametextController = TextEditingController();
  final TextEditingController _emailtextController = TextEditingController();
  final TextEditingController _phonenotextController = TextEditingController();
  final TextEditingController _dobtextController = TextEditingController();
  final TextEditingController _placetextController = TextEditingController();
  final TextEditingController _posttextController = TextEditingController();
  final TextEditingController _gendertextController = TextEditingController();
  final TextEditingController _citytextController = TextEditingController();
  final TextEditingController _statetextController = TextEditingController();
  final TextEditingController _districtcontroller = TextEditingController();
  final TextEditingController _pincodetextController = TextEditingController();
  final TextEditingController _latitudetextController = TextEditingController();
  final TextEditingController _longitudetextController = TextEditingController();

  File? _selectedImage;
  String _imageUrl = "";
  bool _isLoading = false;

  late AnimationController _waveCtrl, _petalCtrl, _entranceCtrl, _pulseCtrl;
  late Animation<double> _entranceFade, _entranceScale, _pulse;
  late Animation<Offset> _entranceSlide;

  final List<_Petal> _petals = [];
  final math.Random _rng = math.Random();

  _editprofileState() {
    _fetchProfileData();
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
    final colors = [const Color(0xFFF0ABFC), const Color(0xFFFDA4AF),
      const Color(0xFFC084FC), const Color(0xFFFBCFE8), const Color(0xFFE879F9)];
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
    _nametextController.dispose();
    _emailtextController.dispose();
    _phonenotextController.dispose();
    _dobtextController.dispose();
    _placetextController.dispose();
    _posttextController.dispose();
    _gendertextController.dispose();
    _citytextController.dispose();
    _statetextController.dispose();
    _districtcontroller.dispose();
    _pincodetextController.dispose();
    _latitudetextController.dispose();
    _longitudetextController.dispose();
    super.dispose();
  }

  Future<void> _fetchProfileData() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    String img = sh.getString('img_url').toString();

    final urls = Uri.parse('$url/userviewprofile_post/');
    try {
      final response = await http.post(urls, body: {'lid': lid});
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          setState(() {
            _nametextController.text = jsonDecode(response.body)['name'];
            _dobtextController.text = jsonDecode(response.body)['dob'];
            _gendertextController.text = jsonDecode(response.body)['gender'];
            _emailtextController.text = jsonDecode(response.body)['email'];
            _phonenotextController.text = jsonDecode(response.body)['phone'];
            _placetextController.text = jsonDecode(response.body)['place'];
            _posttextController.text = jsonDecode(response.body)['post'];
            _pincodetextController.text = jsonDecode(response.body)['pincode'];
            _citytextController.text = jsonDecode(response.body)['city'];
            _statetextController.text = jsonDecode(response.body)['state'];
            _districtcontroller.text = jsonDecode(response.body)['district'];
            _latitudetextController.text = jsonDecode(response.body)['latitude'];
            _longitudetextController.text = jsonDecode(response.body)['longitude'];
            _imageUrl = img + jsonDecode(response.body)['image'];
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

  Future<void> _chooseImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    } else {
      Fluttertoast.showToast(msg: "No image selected");
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime today = DateTime.now();
    final DateTime eighteenYearsAgo = DateTime(
      today.year - 18,
      today.month,
      today.day,
    );

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: eighteenYearsAgo,
      firstDate: DateTime(1900),
      lastDate: eighteenYearsAgo,
    );

    if (picked != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(picked);
      setState(() {
        _dobtextController.text = formattedDate;
      });
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) {
      Fluttertoast.showToast(msg: "Please fill all required fields");
      return;
    }

    setState(() => _isLoading = true);

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? lid = sh.getString('lid');

    if (url == null) {
      Fluttertoast.showToast(msg: "Server URL not found.");
      setState(() => _isLoading = false);
      return;
    }

    final uri = Uri.parse('$url/useredit_profile_post/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['lid'] = lid!;
    request.fields['name'] = _nametextController.text;
    request.fields['email'] = _emailtextController.text;
    request.fields['phone'] = _phonenotextController.text;
    request.fields['dob'] = _dobtextController.text;
    request.fields['place'] = _placetextController.text;
    request.fields['post'] = _posttextController.text;
    request.fields['gender'] = _gendertextController.text;
    request.fields['district'] = _districtcontroller.text;
    request.fields['city'] = _citytextController.text;
    request.fields['state'] = _statetextController.text;
    request.fields['pincode'] = _pincodetextController.text;
    request.fields['latitude'] = _latitudetextController.text;
    request.fields['longitude'] = _longitudetextController.text;

    if (_selectedImage != null) {
      request.files.add(await http.MultipartFile.fromPath('photo', _selectedImage!.path));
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
                Text('Profile Updated!'),
              ],
            ),
            content: const Text(
              'Your profile has been updated successfully.',
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => ViewProfilePage(title: '')),
                  );
                },
                child: const Text('View Profile'),
              ),
            ],
          ),
        );
      } else if (response.statusCode == 200 && data['status'] == 'email') {
        Fluttertoast.showToast(msg: "Email not available");
        setState(() => _isLoading = false);
      } else if (response.statusCode == 200 && data['status'] == 'phone') {
        Fluttertoast.showToast(msg: "Phone not available");
        setState(() => _isLoading = false);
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
                                        colors: [Color(0xFFD946EF), Color(0xFF9333EA)],
                                      ),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFFD946EF).withOpacity(0.4),
                                          blurRadius: _pulse.value * 12,
                                          spreadRadius: _pulse.value * 3,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.edit_rounded,
                                      size: 45,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ShaderMask(
                                  shaderCallback: (b) => const LinearGradient(
                                    colors: [Color(0xFF9333EA), Color(0xFFD946EF)],
                                  ).createShader(b),
                                  child: const Text(
                                    'Edit Profile',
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
                                  "Update your personal information",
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
                                  // Profile Image Section
                                  GestureDetector(
                                    onTap: _chooseImage,
                                    child: Container(
                                      width: 100,
                                      height: 100,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            const Color(0xFFD946EF).withOpacity(0.2),
                                            const Color(0xFF9333EA).withOpacity(0.2),
                                          ],
                                        ),
                                        border: Border.all(
                                          color: const Color(0xFFD946EF),
                                          width: 2,
                                        ),
                                      ),
                                      child: ClipOval(
                                        child: _selectedImage != null
                                            ? Image.file(
                                          _selectedImage!,
                                          width: 100,
                                          height: 100,
                                          fit: BoxFit.cover,
                                        )
                                            : _imageUrl.isNotEmpty
                                            ? Image.network(
                                          _imageUrl,
                                          width: 100,
                                          height: 100,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) => const Icon(
                                            Icons.person_rounded,
                                            size: 50,
                                            color: Color(0xFFD946EF),
                                          ),
                                        )
                                            : Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.camera_alt_rounded,
                                              size: 32,
                                              color: const Color(0xFFD946EF),
                                            ),
                                            const SizedBox(height: 4),
                                            const Text(
                                              'Change Photo',
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: Color(0xFFD946EF),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  // Personal Information Section
                                  const Text(
                                    'Personal Information',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFD946EF),
                                    ),
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _nametextController,
                                    label: 'Full Name',
                                    hint: 'Enter your full name',
                                    icon: Icons.person_outline,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Name is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _dobtextController,
                                    label: 'Date of Birth',
                                    hint: 'YYYY-MM-DD',
                                    icon: Icons.cake_outlined,
                                    readOnly: true,
                                    onTap: () => _selectDate(context),
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Date of birth is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _gendertextController,
                                    label: 'Gender',
                                    hint: 'Enter your gender',
                                    icon: Icons.wc_outlined,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Gender is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  // Contact Information Section
                                  const Text(
                                    'Contact Information',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFD946EF),
                                    ),
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _emailtextController,
                                    label: 'Email Address',
                                    hint: 'your@email.com',
                                    icon: Icons.email_outlined,
                                    keyboardType: TextInputType.emailAddress,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Email is required';
                                      }
                                      if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                                        return 'Enter a valid email';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _phonenotextController,
                                    label: 'Phone Number',
                                    hint: '10-digit mobile number',
                                    icon: Icons.phone_outlined,
                                    keyboardType: TextInputType.phone,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Phone number is required';
                                      }
                                      if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                                        return 'Enter a valid 10-digit phone number';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  // Address Information Section
                                  const Text(
                                    'Address Information',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFD946EF),
                                    ),
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _placetextController,
                                    label: 'Place',
                                    hint: 'Enter your place',
                                    icon: Icons.location_on_outlined,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Place is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _posttextController,
                                    label: 'Post',
                                    hint: 'Enter your post office',
                                    icon: Icons.local_post_office_outlined,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Post is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _citytextController,
                                    label: 'City',
                                    hint: 'Enter your city',
                                    icon: Icons.business_outlined,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'City is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _districtcontroller,
                                    label: 'District',
                                    hint: 'Enter your district',
                                    icon: Icons.map_outlined,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'District is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _statetextController,
                                    label: 'State',
                                    hint: 'Enter your state',
                                    icon: Icons.flag_outlined,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'State is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  _GradientTextField(
                                    controller: _pincodetextController,
                                    label: 'Pincode',
                                    hint: 'Enter pincode',
                                    icon: Icons.pin_drop_outlined,
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Pincode is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  // Location Section
                                  const Text(
                                    'Emergency Location',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFD946EF),
                                    ),
                                  ),
                                  const SizedBox(height: 16),

                                  Row(
                                    children: [
                                      Expanded(
                                        child: _GradientTextField(
                                          controller: _latitudetextController,
                                          label: 'Latitude',
                                          hint: 'Enter latitude',
                                          icon: Icons.gps_fixed,
                                          keyboardType: TextInputType.number,
                                          validator: (value) {
                                            if (value == null || value.trim().isEmpty) {
                                              return 'Latitude required';
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: _GradientTextField(
                                          controller: _longitudetextController,
                                          label: 'Longitude',
                                          hint: 'Enter longitude',
                                          icon: Icons.gps_fixed,
                                          keyboardType: TextInputType.number,
                                          validator: (value) {
                                            if (value == null || value.trim().isEmpty) {
                                              return 'Longitude required';
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 32),

                                  // Submit Button
                                  SizedBox(
                                    width: double.infinity,
                                    height: 56,
                                    child: ElevatedButton(
                                      onPressed: _isLoading ? null : _updateProfile,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFFD946EF),
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        elevation: 5,
                                        shadowColor: const Color(0xFFD946EF).withOpacity(0.4),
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
                                            'Update Profile',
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
                          const Text(
                            'Keep your information up to date for better safety',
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
}