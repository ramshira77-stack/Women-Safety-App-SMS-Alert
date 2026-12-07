// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:video_player/video_player.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:womensafety/womensafetyofficer/womenhome.dart';
//
// import 'newhome.dart';
// void main() {
//   runApp( editmotivation(title: '',));
// }
//
// class editmotivation extends StatefulWidget {
//   const editmotivation({super.key, required this.title});
//
//   final String title;
//   @override
//   State<editmotivation> createState() => _editmotivationState();
//
// }
// class _editmotivationState extends State<editmotivation> {
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _discriptiontextController = TextEditingController();
//   final TextEditingController _titletextController = TextEditingController();
//
// _editmotivationState(){
//   _send_data();
// }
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
//   void _send_data() async{
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String mid = sh.getString('mid').toString();
//     String img = sh.getString('img_url').toString();
//
//     final urls = Uri.parse('$url/womenedimotivation_get/');
//     try {
//       final response = await http.post(urls, body: {
//         'mid':mid
//
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//
//           String title=jsonDecode(response.body)['title'].toString();
//           String discription=jsonDecode(response.body)['discription'].toString();
//           String video=img+jsonDecode(response.body)['video'].toString();
//
//           setState(() {
//
//             _titletextController.text= title;
//             _discriptiontextController.text= discription;
//             video_= video;
//
//           });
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
// String video_='';
//
//   Future<void> _sendData() async {
//
//     if (_selectedVideo == null) {
//       Fluttertoast.showToast(msg: "Please select a video");
//       return;
//     }
//     String title = _titletextController.text;
//     String discription = _discriptiontextController.text;
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? url = sh.getString('url');
//     String? mid = sh.getString('mid');
//
//     if (url == null) {
//       Fluttertoast.showToast(msg: "Server URL not found.");
//       return;
//     }
//
//     final uri = Uri.parse('$url/womeneditmotivation_post/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['title'] = title;
//     request.fields['discription'] = discription;
//     request.fields['mid'] = mid!;
//
//
//     if (_selectedVideo != null) {
//       request.files.add(await http.MultipartFile.fromPath('video', _selectedVideo!.path));
//     }
//
//     try {
//       var response = await request.send();
//       var respStr = await response.stream.bytesToString();
//       var data = jsonDecode(respStr);
//
//       if (response.statusCode == 200 && data['status'] == 'ok') {
//         Fluttertoast.showToast(msg: "Submitted successfully.");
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
//           MaterialPageRoute(builder: (context) => const womenhome()),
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
//                   controller: _titletextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your title',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Field is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _discriptiontextController,
//                   maxLines: 3,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your discription',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Field is required';
//                     }
//                     return null;
//                   },
//                 ), const SizedBox(height: 20),
//                 _selectedVideo != null && _videoController != null && _videoController!.value.isInitialized
//                     ? SizedBox(
//                   height: 200,
//                   child: VideoPlayer(_videoController!),
//                 )
//                     : ElevatedButton(
//                   onPressed: () async {
//                     if (video_.isNotEmpty) {
//                       await launchUrl(Uri.parse(video_), mode: LaunchMode.externalApplication);
//                     }
//                   },
//                   child: const Text("Watch Video"),
//                 ),
//                 const SizedBox(height: 10),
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

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';
import 'package:file_picker/file_picker.dart';
import 'package:womensafety/womensafetyofficer/womenhome.dart';

import 'newhome.dart';

void main() {
  runApp(const EditMotivation(title: ''));
}

// Professional Color Palette
class AppColors {
  static const primary = Color(0xFF2563EB); // Deep Purple
  static const primaryDark = Color(0xFF2563EB);
  static const primaryLight = Color(0xFFB87DC6);
  static const secondary = Color(0xFFE91E63); // Rose
  static const accent = Color(0xFF00ACC1); // Teal
  static const background = Color(0xFFF8F9FA);
  static const surface = Color(0xFFFFFFFF);
  static const text = Color(0xFF2C3E50);
  static const textLight = Color(0xFF7F8C8D);
  static const success = Color(0xFF27AE60);
  static const error = Color(0xFFE74C3C);
  static const warning = Color(0xFFF39C12);
  static const border = Color(0xFFE0E0E0);
}

class EditMotivation extends StatefulWidget {
  const EditMotivation({super.key, required this.title});

  final String title;

  @override
  State<EditMotivation> createState() => _EditMotivationState();
}

class _EditMotivationState extends State<EditMotivation> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();

  File? _selectedVideo;
  VideoPlayerController? _videoController;
  String _existingVideoUrl = '';
  bool _isLoading = true;
  bool _isSubmitting = false;
  bool _isPlayingOriginal = false;

  @override
  void initState() {
    super.initState();
    _loadMotivationData();
  }

  Future<void> _loadMotivationData() async {
    setState(() => _isLoading = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String mid = sh.getString('mid').toString();
      String img = sh.getString('img_url').toString();

      final urls = Uri.parse('$url/womenedimotivation_get/');
      final response = await http.post(urls, body: {'mid': mid});

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String title = jsonDecode(response.body)['title'].toString();
          String description = jsonDecode(response.body)['discription'].toString();
          String video = img + jsonDecode(response.body)['video'].toString();

          setState(() {
            _titleController.text = title;
            _descriptionController.text = description;
            _existingVideoUrl = video;
            _isLoading = false;
          });
        } else {
          Fluttertoast.showToast(msg: 'Motivation not found');
          setState(() => _isLoading = false);
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
        setState(() => _isLoading = false);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
      setState(() => _isLoading = false);
    }
  }

  Future<void> _pickVideo() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.video);
    if (result != null && result.files.single.path != null) {
      setState(() {
        _selectedVideo = File(result.files.single.path!);
        _isPlayingOriginal = false;
      });

      _videoController = VideoPlayerController.file(_selectedVideo!)
        ..initialize().then((_) {
          setState(() {});
          _videoController!.pause();
        });

      Fluttertoast.showToast(
        msg: "Video selected successfully",
        backgroundColor: AppColors.success,
        textColor: Colors.white,
      );
    } else {
      Fluttertoast.showToast(
        msg: "No video selected",
        backgroundColor: AppColors.error,
        textColor: Colors.white,
      );
    }
  }

  Future<void> _removeNewVideo() async {
    setState(() {
      _videoController?.dispose();
      _videoController = null;
      _selectedVideo = null;
    });
    Fluttertoast.showToast(
      msg: "New video removed",
      backgroundColor: AppColors.textLight,
      textColor: Colors.white,
    );
  }

  Future<void> _playOriginalVideo() async {
    if (_existingVideoUrl.isNotEmpty) {
      setState(() => _isPlayingOriginal = true);
      try {
        await launchUrl(Uri.parse(_existingVideoUrl), mode: LaunchMode.externalApplication);
      } catch (e) {
        Fluttertoast.showToast(msg: "Cannot play video");
      } finally {
        setState(() => _isPlayingOriginal = false);
      }
    }
  }

  Future<void> _updateMotivation() async {
    if (!_formKey.currentState!.validate()) return;

    String title = _titleController.text.trim();
    String description = _descriptionController.text.trim();

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? mid = sh.getString('mid');

    if (url == null) {
      Fluttertoast.showToast(
        msg: "Server URL not found.",
        backgroundColor: AppColors.error,
        textColor: Colors.white,
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final uri = Uri.parse('$url/womeneditmotivation_post/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['title'] = title;
    request.fields['discription'] = description;
    request.fields['mid'] = mid!;

    if (_selectedVideo != null) {
      request.files.add(await http.MultipartFile.fromPath('video', _selectedVideo!.path));
    }

    try {
      var response = await request.send();
      var respStr = await response.stream.bytesToString();
      var data = jsonDecode(respStr);

      setState(() => _isSubmitting = false);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        Fluttertoast.showToast(
          msg: "Motivation updated successfully! ✨",
          backgroundColor: AppColors.success,
          textColor: Colors.white,
        );

        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const womenhome()),
            );
          }
        });
      } else {
        Fluttertoast.showToast(
          msg: data['message'] ?? "Update failed",
          backgroundColor: AppColors.error,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      setState(() => _isSubmitting = false);
      Fluttertoast.showToast(
        msg: "Error: $e",
        backgroundColor: AppColors.error,
        textColor: Colors.white,
      );
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _descriptionController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const womenhome()),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: _buildAppBar(),
        body: _isLoading ? _buildLoadingIndicator() : _buildBody(),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        'Edit Motivation',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      centerTitle: true,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, size: 20),
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const womenhome()),
          );
        },
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(20),
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
          SizedBox(height: 16),
          Text(
            'Loading motivation data...',
            style: TextStyle(color: AppColors.textLight),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildTitleField(),
            const SizedBox(height: 20),
            _buildDescriptionField(),
            const SizedBox(height: 24),
            _buildVideoSection(),
            const SizedBox(height: 32),
            _buildSubmitButton(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.secondary.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.edit_note,
              color: AppColors.primary,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Edit Motivation',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Update your motivational content',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Title',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _titleController,
          decoration: InputDecoration(
            hintText: 'Enter a compelling title',
            hintStyle: const TextStyle(color: AppColors.textLight),
            prefixIcon: const Icon(Icons.title, color: AppColors.primary, size: 20),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            filled: true,
            fillColor: AppColors.surface,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter a title';
            }
            if (value.length < 3) {
              return 'Title must be at least 3 characters';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Description',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _descriptionController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Share an inspiring message...',
            hintStyle: const TextStyle(color: AppColors.textLight),
            prefixIcon: const Icon(Icons.description, color: AppColors.primary, size: 20),
            alignLabelWithHint: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            filled: true,
            fillColor: AppColors.surface,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter a description';
            }
            if (value.length < 10) {
              return 'Description must be at least 10 characters';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildVideoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Motivational Video',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 12),

        // Current Video Section
        if (_existingVideoUrl.isNotEmpty && _selectedVideo == null) ...[
          _buildCurrentVideoCard(),
          const SizedBox(height: 16),
        ],

        // New Video Upload Section
        if (_selectedVideo == null) ...[
          _buildUploadCard(),
        ] else ...[
          _buildNewVideoPreviewCard(),
        ],

        const SizedBox(height: 8),
        Text(
          'Supported formats: MP4, MOV, AVI (Max 100MB)',
          style: TextStyle(
            fontSize: 11,
            color: AppColors.textLight,
          ),
        ),
      ],
    );
  }

  Widget _buildCurrentVideoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.success.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.video_library,
                  color: AppColors.success,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Current Video',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
              ),
              if (!_isPlayingOriginal)
                TextButton.icon(
                  onPressed: _playOriginalVideo,
                  icon: const Icon(Icons.play_arrow, size: 16),
                  label: const Text('Watch'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                  ),
                ),
              if (_isPlayingOriginal)
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Click "Watch" to view the current video',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadCard() {
    return GestureDetector(
      onTap: _pickVideo,
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.border,
            style: BorderStyle.solid,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.cloud_upload_outlined,
                color: AppColors.primary,
                size: 36,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Upload New Video',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Replace existing video',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNewVideoPreviewCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_videoController != null && _videoController!.value.isInitialized)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: AspectRatio(
                aspectRatio: _videoController!.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    VideoPlayer(_videoController!),
                    Positioned(
                      child: IconButton(
                        icon: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _videoController!.value.isPlaying
                                ? Icons.pause
                                : Icons.play_arrow,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            if (_videoController!.value.isPlaying) {
                              _videoController!.pause();
                            } else {
                              _videoController!.play();
                            }
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Icon(Icons.video_file, color: AppColors.primary, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _selectedVideo!.path.split('/').last,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${(_selectedVideo!.lengthSync() / 1024 / 1024).toStringAsFixed(2)} MB',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: AppColors.error),
                  onPressed: _removeNewVideo,
                  tooltip: 'Remove video',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: _isSubmitting ? null : _updateMotivation,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              disabledBackgroundColor: AppColors.primary.withOpacity(0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 2,
            ),
            child: _isSubmitting
                ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
                : const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.update, size: 20),
                SizedBox(width: 8),
                Text(
                  'Update Motivation',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextButton.icon(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const womenhome()),
            );
          },
          icon: const Icon(Icons.arrow_back, size: 18),
          label: const Text('Cancel'),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.textLight,
          ),
        ),
      ],
    );
  }
}