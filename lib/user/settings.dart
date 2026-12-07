// // import 'dart:convert';
// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:image_picker/image_picker.dart';
// // import 'package:shecare/user/user_home.dart';
// // import 'package:shecare/user/view_contacts.dart';
// //
// //
// //
// // void main() {
// //   runApp( settings(title: '',));
// // }
// //
// // class settings extends StatefulWidget {
// //   const settings({super.key, required this.title});
// //
// //   final String title;
// //   @override
// //   State<settings> createState() => _settingsState();
// //
// // }
// // class _settingsState extends State<settings> {
// //   _settingsState(){
// //     _send_data();
// //   }
// //
// //   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
// //   String id_='';
// // String type='audio';
// // List<String> droptype=['audio','video'];
// //
// //
// //   // File? _selectedImage;
// //   // Future<void> _chooseImage() async {
// //   //   final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
// //   //   if (pickedFile != null) {
// //   //     setState(() {
// //   //       _selectedImage = File(pickedFile.path);
// //   //     });
// //   //   }
// //   //   else {
// //   //     Fluttertoast.showToast(msg: "No image selected");
// //   //   }
// //   // }
// //
// //   Future<void> _sendData() async {
// //
// //
// //     SharedPreferences sh = await SharedPreferences.getInstance();
// //     String? url = sh.getString('url');
// //     String? lid = sh.getString('lid');
// //
// //     if (url == null) {
// //       Fluttertoast.showToast(msg: "Server URL not found.");
// //       return;
// //     }
// //
// //     final uri = Uri.parse('$url/settings/');
// //     var request = http.MultipartRequest('POST', uri);
// //
// //     request.fields['lid']=lid!;
// //     request.fields['type']=type;
// //     request.fields['id']=id_.toString();
// //
// //
// //
// //
// //     try {
// //       var response = await request.send();
// //       var respStr = await response.stream.bytesToString();
// //       var data = jsonDecode(respStr);
// //
// //       if (response.statusCode == 200 && data['status'] == 'ok') {
// //         Fluttertoast.showToast(msg: "Submitted successfully.");
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (context) => const settings(title: '',)),
// //         );
// //       } else {
// //         Fluttertoast.showToast(msg: "Submission failed.");
// //       }
// //     } catch (e) {
// //       Fluttertoast.showToast(msg: "Error: $e");
// //     }
// //   }
// //
// //
// //   String type_="";
// //
// //
// //   void _send_data() async{
// //
// //
// //
// //     SharedPreferences sh = await SharedPreferences.getInstance();
// //     String url = sh.getString('url').toString();
// //     String img_url = sh.getString('img_url').toString();
// //     String lid = sh.getString('lid').toString();
// //
// //     final urls = Uri.parse('$url/view_settings/');
// //     try {
// //       final response = await http.post(urls, body: {
// //         'lid':lid
// //
// //
// //
// //       });
// //       if (response.statusCode == 200) {
// //         String status = jsonDecode(response.body)['status'];
// //         if (status=='ok') {
// //
// //           String type=jsonDecode(response.body)['type'];
// //           String fid=jsonDecode(response.body)['id'].toString();
// //           print('$fid,000000000000000000000000000000000000000000');
// //
// //           setState(() {
// //
// //
// //             type_=type;
// //             id_=fid;
// //           });
// //
// //
// //
// //
// //
// //         }else {
// //           Fluttertoast.showToast(msg: 'Not Found');
// //         }
// //       }
// //       else {
// //         Fluttertoast.showToast(msg: 'Network Error');
// //       }
// //     }
// //     catch (e){
// //       Fluttertoast.showToast(msg: e.toString());
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return WillPopScope(
// //       onWillPop: () async {
// //         Navigator.pushReplacement(
// //           context,
// //           MaterialPageRoute(builder: (context) => const UserHome()),
// //         );
// //         return false;
// //       },
// //       child: Scaffold(
// //         appBar: AppBar(
// //           title: Text(widget.title),
// //           centerTitle: true,
// //           backgroundColor: Theme.of(context).colorScheme.primary,
// //           foregroundColor: Colors.white,
// //         ),
// //         body: SingleChildScrollView(
// //           padding: const EdgeInsets.all(16),
// //           child: Form(
// //             key: _formKey,
// //             child: Column(
// //               children: [
// //
// //                DropdownButton(value:type, items: droptype.map((String value){
// //                  return DropdownMenuItem(value:value, child: Text(value));
// //
// //                }).toList(), onChanged: (newvalue){
// //                  setState(() {
// //                    type=newvalue!;
// //                  });
// //                }
// //                ),
// //                 const SizedBox(height: 20),
// //                 ElevatedButton(
// //                   onPressed: () {
// //                     if (_formKey.currentState!.validate()) {
// //                       _sendData();
// //                     } else {
// //                       Fluttertoast.showToast(msg: "Please fix errors in the form");
// //                     }
// //                   },
// //                   child: const Text("Submit",style: TextStyle(color: Colors.white),),
// //                   style: ElevatedButton.styleFrom(
// //                     minimumSize: const Size.fromHeight(50),
// //                   ),
// //                 ),
// //
// //
// //                 Text('The selected type is: $type_')
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// //new code
//
// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:sms_sender/sms_sender.dart';
// import 'newhome.dart';
//
//
// void main() {
//
//   runApp(const settings(title: 'settings'));
//
// }
//
// class settings extends StatefulWidget {
//   const settings({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<settings> createState() => _settingsState();
// }
//
// class _settingsState extends State<settings> with TickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//
//   _settingsState() {
//     _send_data();
//   }
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   String id_ = '';
//   String selectedType = 'audio';
//   String currentType = '';
//   bool _isLoading = false;
//
//   final List<Map<String, dynamic>> mediaTypes = [
//     {'value': 'audio', 'label': 'Audio Only', 'icon': Icons.audiotrack, 'description': 'Record audio for evidence'},
//     {'value': 'video', 'label': 'Video Recording', 'icon': Icons.videocam, 'description': 'Record video for evidence'},
//   ];
//
//   List<Map<String, dynamic>> users = [];
//
//
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   Future<void> _sendData() async {
//     setState(() => _isLoading = true);
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     sh.setString("filetype", selectedType);
//
//   }
//
//   void _send_data() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String filetype= sh.getString("filetype").toString();
//
//     if(filetype == "")
//       {
//         filetype="audio";
//       }
//       setState(() {
//         currentType = filetype;
//         selectedType = filetype;
//       });
//   }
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
//         backgroundColor: const Color(0xFFF8F9FF),
//         appBar: AppBar(
//           leading: Container(
//             margin: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.2),
//               shape: BoxShape.circle,
//             ),
//             child: IconButton(
//               icon: const Icon(Icons.arrow_back, color: Colors.white),
//               onPressed: () => Navigator.pop(context),
//             ),
//           ),
//           flexibleSpace: Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFFE91E63), Color(0xFF9C27B0)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//           ),
//           title: const Text(
//             'Media settings',
//             style: TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.w600,
//               fontSize: 22,
//             ),
//           ),
//           centerTitle: true,
//           elevation: 0,
//           actions: [
//             Container(
//               margin: const EdgeInsets.only(right: 16),
//               child: IconButton(
//                 icon: const Icon(Icons.help_outline, color: Colors.white),
//                 onPressed: _showHelpDialog,
//               ),
//             ),
//           ],
//         ),
//         body: _isLoading
//             ? Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const CircularProgressIndicator(
//                 valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFE91E63)),
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 'Updating settings...',
//                 style: TextStyle(color: Colors.grey.shade600),
//               ),
//             ],
//           ),
//         )
//             : SingleChildScrollView(
//           physics: const BouncingScrollPhysics(),
//           padding: const EdgeInsets.all(20),
//           child: FadeTransition(
//             opacity: _fadeAnimation,
//             child: SlideTransition(
//               position: _slideAnimation,
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     // Header Illustration
//                     Container(
//                       padding: const EdgeInsets.all(25),
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFFE91E63), Color(0xFF9C27B0)],
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                         ),
//                         borderRadius: BorderRadius.circular(25),
//                         boxShadow: [
//                           BoxShadow(
//                             color: const Color(0xFFE91E63).withOpacity(0.3),
//                             blurRadius: 20,
//                             offset: const Offset(0, 10),
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(12),
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.2),
//                               shape: BoxShape.circle,
//                             ),
//                             child: const Icon(
//                               Icons.settings_applications,
//                               color: Colors.white,
//                               size: 40,
//                             ),
//                           ),
//                           const SizedBox(width: 15),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Media Recording',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 5),
//                                 Text(
//                                   'Choose how you want to record evidence in case of emergency',
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.9),
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     const SizedBox(height: 25),
//
//                     // settings Card
//                     Container(
//                       padding: const EdgeInsets.all(20),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(25),
//                         boxShadow: [
//                           BoxShadow(
//                             color: const Color(0xFF9C27B0).withOpacity(0.1),
//                             blurRadius: 20,
//                             offset: const Offset(0, 10),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Current Setting Display
//                           if (currentType.isNotEmpty) ...[
//                             Container(
//                               padding: const EdgeInsets.all(15),
//                               decoration: BoxDecoration(
//                                 gradient: LinearGradient(
//                                   colors: [
//                                     const Color(0xFFE91E63).withOpacity(0.1),
//                                     const Color(0xFF9C27B0).withOpacity(0.1),
//                                   ],
//                                 ),
//                                 borderRadius: BorderRadius.circular(15),
//                                 border: Border.all(
//                                   color: const Color(0xFFE91E63).withOpacity(0.3),
//                                 ),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Icon(
//                                     currentType == 'audio' ? Icons.audiotrack : Icons.videocam,
//                                     color: const Color(0xFFE91E63),
//                                     size: 24,
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       const Text(
//                                         'Current Setting',
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                       Text(
//                                         currentType == 'audio' ? 'Audio Recording' : 'Video Recording',
//                                         style: const TextStyle(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.bold,
//                                           color: Color(0xFF2D3436),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(height: 20),
//                           ],
//
//                           _buildSectionHeader(
//                             icon: Icons.record_voice_over,
//                             title: 'Select Recording Mode',
//                           ),
//
//                           const SizedBox(height: 15),
//
//                           // Media Type Options
//                           ...mediaTypes.map((type) => _buildMediaOption(type)),
//
//                           const SizedBox(height: 25),
//                           _buildDivider(),
//
//                           // Info Section
//                           Container(
//                             padding: const EdgeInsets.all(15),
//                             decoration: BoxDecoration(
//                               color: const Color(0xFFE91E63).withOpacity(0.05),
//                               borderRadius: BorderRadius.circular(15),
//                               border: Border.all(
//                                 color: const Color(0xFFE91E63).withOpacity(0.2),
//                               ),
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Icon(
//                                       Icons.info_outline,
//                                       color: const Color(0xFFE91E63),
//                                       size: 18,
//                                     ),
//                                     const SizedBox(width: 8),
//                                     const Text(
//                                       'About Recording Modes',
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.w600,
//                                         color: Color(0xFF2D3436),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 10),
//                                 _buildInfoRow(
//                                   icon: Icons.audiotrack,
//                                   color: const Color(0xFFE91E63),
//                                   text: 'Audio: Records only sound, uses less battery',
//                                 ),
//                                 const SizedBox(height: 5),
//                                 _buildInfoRow(
//                                   icon: Icons.videocam,
//                                   color: const Color(0xFF9C27B0),
//                                   text: 'Video: Records only video',
//                                 ),
//                               ],
//                             ),
//                           ),
//
//                           const SizedBox(height: 25),
//
//                           // Action Buttons
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: _buildActionButton(
//                                   label: 'Cancel',
//                                   onPressed: () {
//                                     Navigator.pop(context);
//                                   },
//                                   isPrimary: false,
//                                 ),
//                               ),
//                               const SizedBox(width: 15),
//                               Expanded(
//                                 child: _buildActionButton(
//                                   label: 'Save Changes',
//                                   onPressed: () {
//                                     if (_formKey.currentState!.validate()) {
//                                       _sendData();
//                                     }
//                                   },
//                                   isPrimary: true,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     // Preview Card (shows what's selected)
//                     if (selectedType.isNotEmpty)
//                       Container(
//                         padding: const EdgeInsets.all(15),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             color: const Color(0xFF9C27B0).withOpacity(0.3),
//                           ),
//                         ),
//                         child: Row(
//                           children: [
//                             Icon(
//                               Icons.preview,
//                               color: const Color(0xFF9C27B0),
//                               size: 20,
//                             ),
//                             const SizedBox(width: 10),
//                             Expanded(
//                               child: Text(
//                                 'Ready to record in ${selectedType == 'audio' ? 'Audio' : 'Video'} mode',
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   color: Color(0xFF2D3436),
//                                 ),
//                               ),
//                             ),
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 10,
//                                 vertical: 5,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFFE91E63).withOpacity(0.1),
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Icon(
//                                     Icons.circle,
//                                     color: const Color(0xFF4CAF50),
//                                     size: 8,
//                                   ),
//                                   const SizedBox(width: 4),
//                                   const Text(
//                                     'Active',
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       color: Color(0xFF4CAF50),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSectionHeader({required IconData icon, required String title}) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(6),
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Color(0xFFE91E63), Color(0xFF9C27B0)],
//             ),
//             borderRadius: BorderRadius.all(Radius.circular(8)),
//           ),
//           child: Icon(icon, color: Colors.white, size: 16),
//         ),
//         const SizedBox(width: 10),
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//             color: Color(0xFF2D3436),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildMediaOption(Map<String, dynamic> type) {
//     bool isSelected = selectedType == type['value'];
//
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           selectedType = type['value'];
//         });
//       },
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         padding: const EdgeInsets.all(15),
//         decoration: BoxDecoration(
//           gradient: isSelected
//               ? LinearGradient(
//             colors: [
//               const Color(0xFFE91E63).withOpacity(0.1),
//               const Color(0xFF9C27B0).withOpacity(0.1),
//             ],
//           )
//               : null,
//           color: isSelected ? null : const Color(0xFFF8F9FF),
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(
//             color: isSelected
//                 ? const Color(0xFFE91E63)
//                 : Colors.grey.shade200,
//             width: isSelected ? 2 : 1,
//           ),
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: isSelected
//                     ? const Color(0xFFE91E63)
//                     : Colors.grey.shade200,
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 type['icon'],
//                 color: isSelected ? Colors.white : Colors.grey.shade600,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 15),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     type['label'],
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                       color: isSelected ? const Color(0xFFE91E63) : const Color(0xFF2D3436),
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     type['description'],
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.grey.shade600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             if (isSelected)
//               Container(
//                 padding: const EdgeInsets.all(4),
//                 decoration: const BoxDecoration(
//                   color: Color(0xFFE91E63),
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(
//                   Icons.check,
//                   color: Colors.white,
//                   size: 16,
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInfoRow({required IconData icon, required Color color, required String text}) {
//     return Row(
//       children: [
//         Icon(icon, color: color, size: 14),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Text(
//             text,
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.grey.shade700,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildActionButton({
//     required String label,
//     required VoidCallback onPressed,
//     required bool isPrimary,
//   }) {
//     return Container(
//       height: 50,
//       decoration: BoxDecoration(
//         gradient: isPrimary
//             ? const LinearGradient(
//           colors: [Color(0xFFE91E63), Color(0xFF9C27B0)],
//         )
//             : null,
//         color: isPrimary ? null : Colors.transparent,
//         borderRadius: BorderRadius.circular(12),
//         border: isPrimary ? null : Border.all(color: Colors.grey.shade300),
//       ),
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: isPrimary ? Colors.transparent : Colors.transparent,
//           shadowColor: Colors.transparent,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             color: isPrimary ? Colors.white : const Color(0xFF2D3436),
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDivider() {
//     return Divider(
//       color: Colors.grey.shade200,
//       thickness: 1,
//     );
//   }
//
//   void _showHelpDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('Recording settings'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Choose your preferred recording mode for emergency situations:',
//                 style: TextStyle(fontSize: 14),
//               ),
//               const SizedBox(height: 15),
//               _buildHelpItem(
//                 'Audio Mode',
//                 'Records only audio. Uses less battery and storage. Best for quick voice notes.',
//                 Icons.audiotrack,
//               ),
//               const SizedBox(height: 10),
//               _buildHelpItem(
//                 'Video Mode',
//                 'Records both audio and video. Provides visual evidence but uses more resources.',
//                 Icons.videocam,
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Got it'),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   Widget _buildHelpItem(String title, String description, IconData icon) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, color: const Color(0xFFE91E63), size: 18),
//         const SizedBox(width: 10),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 13,
//                 ),
//               ),
//               Text(
//                 description,
//                 style: const TextStyle(fontSize: 12),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'newhome.dart';

void main() {
  runApp(const MaterialApp(
    home: settings(title: 'Settings'),
  ));
}

class settings extends StatefulWidget {
  const settings({super.key, required this.title});

  final String title;

  @override
  State<settings> createState() => _settingsState();
}

class _settingsState extends State<settings> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String selectedType = 'audio';
  String currentType = '';
  bool _isLoading = false;

  final List<Map<String, dynamic>> mediaTypes = [
    {
      'value': 'audio',
      'label': 'Audio Only',
      'icon': Icons.audiotrack,
      'description': 'Record audio for evidence'
    },
    {
      'value': 'video',
      'label': 'Video Recording',
      'icon': Icons.videocam,
      'description': 'Record video for evidence'
    },
  ];

  @override
  void initState() {
    super.initState();

    // Initialize animation controller
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    // Initialize animations
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeIn,
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOut,
      ),
    );

    // Start animation
    _animationController.forward();

    // Load data
    _send_data();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _sendData() async {
    setState(() => _isLoading = true);

    SharedPreferences sh = await SharedPreferences.getInstance();
    sh.setString("filetype", selectedType);

    Fluttertoast.showToast(msg: "Settings saved successfully!");
    setState(() => _isLoading = false);
  }

  void _send_data() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String filetype = sh.getString("filetype") ?? "audio";

    setState(() {
      currentType = filetype;
      selectedType = filetype;
    });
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
        backgroundColor: const Color(0xFFF8F9FF),
        appBar: AppBar(
          leading: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF80DEEA), Color(0xFF00BCD4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          title: const Text(
            'Media Settings',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 22,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 16),
              child: IconButton(
                icon: const Icon(Icons.help_outline, color: Colors.white),
                onPressed: _showHelpDialog,
              ),
            ),
          ],
        ),
        body: _isLoading
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00BCD4)),
              ),
              const SizedBox(height: 16),
              Text(
                'Updating settings...',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        )
            : SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Header Illustration
                    Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF80DEEA), Color(0xFF00BCD4)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF00BCD4).withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.settings_applications,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Media Recording',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Choose how you want to record evidence in case of emergency',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Settings Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF00BCD4).withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Current Setting Display
                          if (currentType.isNotEmpty) ...[
                            Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFF00BCD4).withOpacity(0.1),
                                    const Color(0xFF80DEEA).withOpacity(0.1),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: const Color(0xFF00BCD4).withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    currentType == 'audio' ? Icons.audiotrack : Icons.videocam,
                                    color: const Color(0xFF00BCD4),
                                    size: 24,
                                  ),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Current Setting',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      Text(
                                        currentType == 'audio' ? 'Audio Recording' : 'Video Recording',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF2D3436),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                          ],

                          _buildSectionHeader(
                            icon: Icons.record_voice_over,
                            title: 'Select Recording Mode',
                          ),

                          const SizedBox(height: 15),

                          // Media Type Options
                          ...mediaTypes.map((type) => _buildMediaOption(type)),

                          const SizedBox(height: 25),
                          _buildDivider(),

                          // Info Section
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: const Color(0xFF00BCD4).withOpacity(0.05),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: const Color(0xFF00BCD4).withOpacity(0.2),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.info_outline,
                                      color: const Color(0xFF00BCD4),
                                      size: 18,
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      'About Recording Modes',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF2D3436),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                _buildInfoRow(
                                  icon: Icons.audiotrack,
                                  color: const Color(0xFF00BCD4),
                                  text: 'Audio: Records only sound, uses less battery',
                                ),
                                const SizedBox(height: 5),
                                _buildInfoRow(
                                  icon: Icons.videocam,
                                  color: const Color(0xFF00BCD4),
                                  text: 'Video: Records only video',
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 25),

                          // Action Buttons
                          Row(
                            children: [
                              Expanded(
                                child: _buildActionButton(
                                  label: 'Cancel',
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  isPrimary: false,
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: _buildActionButton(
                                  label: 'Save Changes',
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      _sendData();
                                    }
                                  },
                                  isPrimary: true,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Preview Card (shows what's selected)
                    if (selectedType.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: const Color(0xFF00BCD4).withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.preview,
                              color: const Color(0xFF00BCD4),
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Ready to record in ${selectedType == 'audio' ? 'Audio' : 'Video'} mode',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF2D3436),
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF00BCD4).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.circle,
                                    color: const Color(0xFF4CAF50),
                                    size: 8,
                                  ),
                                  const SizedBox(width: 4),
                                  const Text(
                                    'Active',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF4CAF50),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader({required IconData icon, required String title}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF80DEEA), Color(0xFF00BCD4)],
            ),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Icon(icon, color: Colors.white, size: 16),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2D3436),
          ),
        ),
      ],
    );
  }

  Widget _buildMediaOption(Map<String, dynamic> type) {
    bool isSelected = selectedType == type['value'];

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = type['value'];
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
            colors: [
              const Color(0xFF00BCD4).withOpacity(0.1),
              const Color(0xFF80DEEA).withOpacity(0.1),
            ],
          )
              : null,
          color: isSelected ? null : const Color(0xFFF8F9FF),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? const Color(0xFF80DEEA) : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF00BCD4) : Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: Icon(
                type['icon'],
                color: isSelected ? Colors.white : Colors.grey.shade600,
                size: 24,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    type['label'],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? const Color(0xFF00BCD4) : const Color(0xFF2D3436),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    type['description'],
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Color(0xFF00BCD4),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 16,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({required IconData icon, required Color color, required String text}) {
    return Row(
      children: [
        Icon(icon, color: color, size: 14),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String label,
    required VoidCallback onPressed,
    required bool isPrimary,
  }) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        gradient: isPrimary
            ? const LinearGradient(
          colors: [Color(0xFF00BCD4), Color(0xFF80DEEA)],
        )
            : null,
        color: isPrimary ? null : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isPrimary ? null : Border.all(color: Colors.grey.shade300),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? Colors.transparent : Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isPrimary ? Colors.white : const Color(0xFF2D3436),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: Colors.grey.shade200,
      thickness: 1,
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Recording Settings'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Choose your preferred recording mode for emergency situations:',
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 15),
              _buildHelpItem(
                'Audio Mode',
                'Records only audio. Uses less battery and storage. Best for quick voice notes.',
                Icons.audiotrack,
              ),
              const SizedBox(height: 10),
              _buildHelpItem(
                'Video Mode',
                'Records both audio and video. Provides visual evidence but uses more resources.',
                Icons.videocam,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Got it'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHelpItem(String title, String description, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: const Color(0xFF00BCD4), size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              Text(
                description,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}