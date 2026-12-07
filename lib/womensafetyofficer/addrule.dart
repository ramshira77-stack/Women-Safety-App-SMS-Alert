// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:video_player/video_player.dart';
// import 'package:file_picker/file_picker.dart';
//
// import 'newhome.dart';
// void main() {
//   runApp( addrule(title: '',));
// }
//
// class addrule extends StatefulWidget {
//   const addrule({super.key, required this.title});
//
//   final String title;
//   @override
//   State<addrule> createState() => _addruleState();
//
// }
// class _addruleState extends State<addrule> {
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _ruletextController = TextEditingController();
//
//
//
//   Future<void> _sendData() async {
//
//     String title = _ruletextController.text;
//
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
//     final uri = Uri.parse('$url/womenaddrule_post/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['rule'] = title;
//     request.fields['lid'] = lid!;
//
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
//                   controller: _ruletextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your rule',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Field is required';
//                     }
//                     return null;
//                   },
//                 ),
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



import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:file_picker/file_picker.dart';
import 'package:womensafety/womensafetyofficer/womenhome.dart';

import 'newhome.dart';

void main() {
  runApp(const AddRule(title: ''));
}

// Professional Color Palette
class AppColors {
  static const primary = Color(0xFF059669); // Deep Purple - Authority & Trust
  static const primaryDark = Color(0xFF5A1E69);
  static const primaryLight = Color(0xFFB87DC6);
  static const secondary = Color(0xFFE91E63); // Rose - Women Empowerment
  static const accent = Color(0xFF00ACC1); // Teal - Safety & Calm
  static const background = Color(0xFFF8F9FA);
  static const surface = Color(0xFFFFFFFF);
  static const text = Color(0xFF2C3E50);
  static const textLight = Color(0xFF7F8C8D);
  static const success = Color(0xFF27AE60);
  static const error = Color(0xFFE74C3C);
  static const warning = Color(0xFFF39C12);
  static const border = Color(0xFFE0E0E0);
}

class AddRule extends StatefulWidget {
  const AddRule({super.key, required this.title});

  final String title;

  @override
  State<AddRule> createState() => _AddRuleState();
}

class _AddRuleState extends State<AddRule> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _ruleController = TextEditingController();
  bool _isSubmitting = false;
  String _selectedCategory = 'General Safety';
  String _selectedPriority = 'High';

  final List<String> _categories = [
    'General Safety',
    'Emergency Protocol',
    'Workplace Safety',
    'Public Transport',
    'Cyber Safety',
    'Legal Rights',
  ];

  final List<String> _priorities = [
    'High',
    'Medium',
    'Low',
  ];

  Future<void> _sendData() async {
    String rule = _ruleController.text.trim();

    if (rule.isEmpty) {
      Fluttertoast.showToast(
        msg: "Please enter a rule",
        backgroundColor: AppColors.error,
        textColor: Colors.white,
      );
      return;
    }

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? lid = sh.getString('lid');

    if (url == null) {
      Fluttertoast.showToast(
        msg: "Server URL not found.",
        backgroundColor: AppColors.error,
        textColor: Colors.white,
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final uri = Uri.parse('$url/womenaddrule_post/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['rule'] = rule;
    request.fields['lid'] = lid!;
    request.fields['category'] = _selectedCategory;
    request.fields['priority'] = _selectedPriority;

    try {
      var response = await request.send();
      var respStr = await response.stream.bytesToString();
      var data = jsonDecode(respStr);

      setState(() => _isSubmitting = false);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        Fluttertoast.showToast(
          msg: "Rule added successfully! ✅",
          backgroundColor: AppColors.success,
          textColor: Colors.white,
        );

        // Clear form after successful submission
        _ruleController.clear();
        setState(() {
          _selectedCategory = 'General Safety';
          _selectedPriority = 'High';
        });

        // Optional: Navigate back after 2 seconds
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
          msg: data['message'] ?? "Submission failed",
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
    _ruleController.dispose();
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
        body: _buildBody(),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        'Add Safety Rule',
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
            _buildRuleInputField(),
            // const SizedBox(height: 24),
            // // _buildCategorySection(),
            // const SizedBox(height: 24),
            // _buildPrioritySection(),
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
              Icons.gavel,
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
                  'Safety Guidelines',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Add new rules to protect and empower women',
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

  Widget _buildRuleInputField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Safety Rule',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.text,
              ),
            ),
            const SizedBox(width: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Required',
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.error,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _ruleController,
          maxLines: 5,
          decoration: InputDecoration(
            hintText: 'Enter the safety rule or guideline...\n\nExample:\n"Always share your live location with trusted contacts when traveling late at night"',
            hintStyle: const TextStyle(color: AppColors.textLight, height: 1.5),
            prefixIcon: const Icon(Icons.security, color: AppColors.primary, size: 20),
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
              return 'Please enter a safety rule';
            }
            if (value.length < 10) {
              return 'Rule must be at least 10 characters';
            }
            return null;
          },
        ),
      ],
    );
  }

  // Widget _buildCategorySection() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const Text(
  //         'Category',
  //         style: TextStyle(
  //           fontSize: 14,
  //           fontWeight: FontWeight.w600,
  //           color: AppColors.text,
  //         ),
  //       ),
  //       const SizedBox(height: 8),
  //       Container(
  //         padding: const EdgeInsets.symmetric(horizontal: 12),
  //         decoration: BoxDecoration(
  //           color: AppColors.surface,
  //           borderRadius: BorderRadius.circular(12),
  //           border: Border.all(color: AppColors.border),
  //         ),
  //         child: DropdownButtonHideUnderline(
  //           child: DropdownButton<String>(
  //             value: _selectedCategory,
  //             icon: const Icon(Icons.arrow_drop_down, color: AppColors.primary),
  //             iconSize: 28,
  //             isExpanded: true,
  //             style: const TextStyle(
  //               fontSize: 14,
  //               color: AppColors.text,
  //             ),
  //             onChanged: (String? newValue) {
  //               setState(() {
  //                 _selectedCategory = newValue!;
  //               });
  //             },
  //             items: _categories.map((String category) {
  //               return DropdownMenuItem<String>(
  //                 value: category,
  //                 child: Row(
  //                   children: [
  //                     _getCategoryIcon(category),
  //                     const SizedBox(width: 12),
  //                     Text(category),
  //                   ],
  //                 ),
  //               );
  //             }).toList(),
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  Widget _getCategoryIcon(String category) {
    IconData icon;
    Color color;

    switch (category) {
      case 'General Safety':
        icon = Icons.security;
        color = AppColors.primary;
        break;
      case 'Emergency Protocol':
        icon = Icons.warning;
        color = AppColors.error;
        break;
      case 'Workplace Safety':
        icon = Icons.business_center;
        color = AppColors.accent;
        break;
      case 'Public Transport':
        icon = Icons.directions_bus;
        color = AppColors.success;
        break;
      case 'Cyber Safety':
        icon = Icons.computer;
        color = AppColors.secondary;
        break;
      case 'Legal Rights':
        icon = Icons.gavel;
        color = AppColors.warning;
        break;
      default:
        icon = Icons.label;
        color = AppColors.textLight;
    }

    return Icon(icon, size: 18, color: color);
  }

  // Widget _buildPrioritySection() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const Text(
  //         'Priority Level',
  //         style: TextStyle(
  //           fontSize: 14,
  //           fontWeight: FontWeight.w600,
  //           color: AppColors.text,
  //         ),
  //       ),
  //       const SizedBox(height: 8),
  //       Row(
  //         children: _priorities.map((String priority) {
  //           bool isSelected = _selectedPriority == priority;
  //           return Expanded(
  //             child: Padding(
  //               padding: const EdgeInsets.symmetric(horizontal: 4),
  //               child: GestureDetector(
  //                 onTap: () {
  //                   setState(() {
  //                     _selectedPriority = priority;
  //                   });
  //                 },
  //                 child: Container(
  //                   padding: const EdgeInsets.symmetric(vertical: 12),
  //                   decoration: BoxDecoration(
  //                     color: isSelected
  //                         ? _getPriorityColor(priority).withOpacity(0.1)
  //                         : AppColors.surface,
  //                     borderRadius: BorderRadius.circular(10),
  //                     border: Border.all(
  //                       color: isSelected
  //                           ? _getPriorityColor(priority)
  //                           : AppColors.border,
  //                       width: isSelected ? 2 : 1,
  //                     ),
  //                   ),
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.center,
  //                     children: [
  //                       Icon(
  //                         _getPriorityIcon(priority),
  //                         size: 18,
  //                         color: isSelected
  //                             ? _getPriorityColor(priority)
  //                             : AppColors.textLight,
  //                       ),
  //                       const SizedBox(width: 6),
  //                       Text(
  //                         priority,
  //                         style: TextStyle(
  //                           fontSize: 13,
  //                           fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
  //                           color: isSelected
  //                               ? _getPriorityColor(priority)
  //                               : AppColors.textLight,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           );
  //         }).toList(),
  //       ),
  //     ],
  //   );
  // }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'High':
        return AppColors.error;
      case 'Medium':
        return AppColors.warning;
      case 'Low':
        return AppColors.success;
      default:
        return AppColors.textLight;
    }
  }

  IconData _getPriorityIcon(String priority) {
    switch (priority) {
      case 'High':
        return Icons.priority_high;
      case 'Medium':
        return Icons.remove;
      case 'Low':
        return Icons.low_priority;
      default:
        return Icons.flag;
    }
  }

  Widget _buildSubmitButton() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: _isSubmitting ? null : () {
              if (_formKey.currentState!.validate()) {
                _sendData();
              }
            },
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
                Icon(Icons.add_circle_outline, size: 20),
                SizedBox(width: 8),
                Text(
                  'Add Safety Rule',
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
