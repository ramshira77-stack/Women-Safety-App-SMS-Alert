


import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shake/shake.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:location/location.dart' as loc;
import 'package:permission_handler/permission_handler.dart';
import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:next_audio_recorder/next_audio_recorder.dart';
import 'package:sms_sender/sms_sender.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';

class ShakeService {
  static final ShakeService _instance = ShakeService._internal();
  factory ShakeService() => _instance;
  ShakeService._internal();

  // Navigator Key
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  // Shake
  ShakeDetector? _detector;
  bool _isShakeDetected = false;
  Timer? _cancelTimer;

  // Location
  late loc.Location _location;
  loc.LocationData? _currentPosition;

  // Camera
  CameraController? _cameraController;
  List<CameraDescription>? cameras;

  // Audio
  final NextAudioRecorder _audioRecorder = NextAudioRecorder();

  // Contacts
  List<Map<String, dynamic>> users = [];

  final int _cancelWindowSeconds = 10;

  // ================= INITIALIZE =================
  Future<void> initialize() async {
    _location = loc.Location();
    await _initLocation();
    await _initCamera();
    _startShakeDetector();
  }

  // ================= LOCATION =================
  Future<void> _initLocation() async {
    bool serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) return;
    }

    var permission = await _location.hasPermission();
    if (permission == loc.PermissionStatus.denied) {
      permission = await _location.requestPermission();
      if (permission != loc.PermissionStatus.granted) return;
    }
  }

  // ================= SHAKE =================
  void _startShakeDetector() {
    _detector = ShakeDetector.autoStart(
      shakeThresholdGravity: 3.5,
      onPhoneShake: (event) {
        if (!_isShakeDetected) {
          _handleShake();
        }
      },
    );
  }

  // Future<void> _handleShake() async {
  //   _isShakeDetected = true;
  //
  //   try {
  //     _currentPosition = await _location.getLocation();
  //   } catch (_) {}
  //
  //   SharedPreferences sh = await SharedPreferences.getInstance();
  //   String status = sh.getString("filetype") ?? "";
  //
  //   if (status == "audio") {
  //     await _startAudioRecording();
  //
  //   } else if (status == "video") {
  //
  //     await _startVideoRecording();
  //   }
  //
  //   _showCancelDialog();
  //
  //   _cancelTimer = Timer(Duration(seconds: _cancelWindowSeconds), () {
  //     if (_isShakeDetected) {
  //       _triggerEmergencyActions();
  //     }
  //   });
  // }
  Future<void> _handleShake() async {
    if (_isShakeDetected) return; // ✅ DOUBLE PROTECTION
    _isShakeDetected = true;

    print("SHAKE TRIGGERED"); // debug

    try {
      _currentPosition = await _location.getLocation();
    } catch (_) {}

    SharedPreferences sh = await SharedPreferences.getInstance();
    String status = sh.getString("filetype") ?? "";
    // String status = sh.getString("filetype") ?? "";

    if (status == "audio") {
      await _startAudioRecording();
    } else if (status == "video") {
      await _startVideoRecording();
    }

    _showCancelDialog();

    _cancelTimer = Timer(Duration(seconds: _cancelWindowSeconds), () {
      if (_isShakeDetected) {
        _triggerEmergencyActions();
      }
    });
  }
  // ================= AUDIO =================
  Future<void> _startAudioRecording() async {
    await Permission.microphone.request();
    await _audioRecorder.startRecorder("emergency_audio.mp4");
  }

  Future<void> _stopAudioRecording() async {
    String? path = await _audioRecorder.stopRecorder();
    print('hello huiydfgh hellooo');
    if (path != null) {
      await _uploadFile(path);
    }
  }

  // ================= VIDEO =================
  Future<void> _initCamera() async {
    await Permission.camera.request();
    await Permission.microphone.request();

    cameras = await availableCameras();

    _cameraController = CameraController(
      cameras![0],
      ResolutionPreset.medium,
      enableAudio: true,
    );

    await _cameraController!.initialize();
  }

  // Future<void> _startVideoRecording() async {
  //   if (_cameraController == null ||
  //       !_cameraController!.value.isInitialized) return;
  //
  //   await _cameraController!.startVideoRecording();
  // }
  //
  Future<void> _stopVideoRecording() async {
    if (!_cameraController!.value.isRecordingVideo) return;

    XFile file = await _cameraController!.stopVideoRecording();
    await _uploadFile(file.path);
  }
  Future<void> _startVideoRecording() async {
    if (_cameraController == null ||
        !_cameraController!.value.isInitialized) return;

    // ✅ ADD THIS CHECK
    if (_cameraController!.value.isRecordingVideo) {
      print("Already recording, skipping...");
      return;
    }

    try {
      await _cameraController!.startVideoRecording();
    } catch (e) {
      print("Video start error: $e");
    }
  }

  // ================= UPLOAD =================
  Future<void> _uploadFile(String filePath) async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? lid = sh.getString('lid');

    if (_currentPosition == null) return;

    if (url == null) return;

    var uri = Uri.parse('$url/senaudiovideo/');
    var request = http.MultipartRequest('POST', uri);

    request.fields['lid'] = lid!;
    request.fields['lat'] = _currentPosition!.latitude.toString();
    request.fields['log'] = _currentPosition!.longitude.toString();
    request.files.add(await http.MultipartFile.fromPath('file', filePath));

    try {
      var response = await request.send();
      if (response.statusCode == 200) {
        Fluttertoast.showToast(msg: "Uploaded successfully");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Upload error");
    }
  }

  // ================= CANCEL =================
  void _showCancelDialog() {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text("🚨 Accident Detected"),
          content: Text("Cancel within 10 seconds if false alarm"),
          actions: [
            ElevatedButton(
              onPressed: () => _cancelAlert(context),
              child: Text("Cancel"),
            )
          ],
        );
      },
    );
  }

  void _cancelAlert(BuildContext context) {
    _isShakeDetected = false;
    _cancelTimer?.cancel();
    Navigator.pop(context);
    Fluttertoast.showToast(msg: "Alert Cancelled");
  }

  Future<void> _callRandomContact() async {
    if (users.isEmpty) {
      debugPrint("No contacts to call.");
      return;
    }



    //// audio recording



    final random = Random();
    var randomUser = users[random.nextInt(users.length)];
    String phone = randomUser['phone'].toString();

    debugPrint("Selected random contact: ${randomUser['name']} - $phone");

    try {
      await FlutterPhoneDirectCaller.callNumber(phone);
      debugPrint("Calling $phone");
    } catch (e) {
      debugPrint("Call failed: $e");
    }
  }
  // ================= EMERGENCY =================
  Future<void> _triggerEmergencyActions() async {
    final context = navigatorKey.currentContext;
    if (context != null) Navigator.pop(context);

    SharedPreferences sh = await SharedPreferences.getInstance();
    String status = sh.getString("filetype") ?? "";

    if (status == "audio") {
      await _stopAudioRecording();
    } else if (status == "video") {
      await _stopVideoRecording();
    }
    // await _sendAlertToServer();   // 🔥 backend alert
    // await loadContacts();
    // await _sendSMSAlerts();
    await _callRandomContact();
    Fluttertoast.showToast(msg: "Emergency Alert Sent 🚑");
    _isShakeDetected = false;
  }

  // ================= CONTACTS =================
  // Future<void> loadContacts() async {
  //   SharedPreferences sh = await SharedPreferences.getInstance();
  //   String url = sh.getString('url') ?? '';
  //   String lid = sh.getString('lid') ?? '';
  //
  //   var response = await http.post(
  //     Uri.parse('$url/view_contacts/'),
  //     body: {'lid': lid},
  //   );
  //
  //   var data = jsonDecode(response.body);
  //   if (data['status'] == 'ok') {
  //     users = List<Map<String, dynamic>>.from(data['data']);
  //   }
  // }

  // ================= SMS =================
  // Future<void> _sendSMSAlerts() async {
  //   if (_currentPosition == null) return;
  //
  //   await Permission.sms.request();
  //
  //   List<Map<String, dynamic>> simCards = await SmsSender.getSimCards();
  //   if (simCards.isEmpty) return;
  //
  //   String link = "https://www.google.com/maps/search/?api=1&query=${_currentPosition!.latitude},${_currentPosition!.longitude}";
  //   print(link);
  //   print('--');
  //
  //   for (var user in users) {
  //     await SmsSender.sendSms(
  //       phoneNumber: user['phone'].toString(),
  //       message: "Emergency! My location: $link",
  //       simSlot: simCards[0]['simSlot'],
  //     );
  //   }
  //
  // }
  // Future<void> _sendAlertToServer() async {
  //   if (_currentPosition == null) return;
  //
  //   SharedPreferences sh = await SharedPreferences.getInstance();
  //   String url = sh.getString('url') ?? '';
  //   String lid = sh.getString('lid') ?? '';
  //
  //   if (url.isEmpty || lid.isEmpty) return;
  //
  //   try {
  //     var response = await http.post(
  //       Uri.parse('$url/user_send_alert/'),
  //       body: {
  //         'lati': _currentPosition!.latitude.toString(),
  //         'long': _currentPosition!.longitude.toString(),
  //         'lid': lid,
  //       },
  //     );
  //
  //     print("Server response: ${response.body}");
  //
  //     if (response.statusCode == 200) {
  //       Fluttertoast.showToast(msg: "Alert sent to server");
  //     } else {
  //       Fluttertoast.showToast(msg: "Server error");
  //     }
  //   } catch (e) {
  //     Fluttertoast.showToast(msg: "API Error: $e");
  //   }
  // }
  // ================= DISPOSE =================
  void dispose() {
    _detector?.stopListening();
    _cancelTimer?.cancel();
    _cameraController?.dispose();
  }
}










