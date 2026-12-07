// import 'dart:math' as math;
// import 'package:flutter/material.dart';
// import 'package:womensafety/login.dart';
// import 'package:womensafety/womensafetyofficer/view_users.dart';
// import 'package:womensafety/womensafetyofficer/viewmotivation.dart';
// import 'package:womensafety/womensafetyofficer/viewprofile.dart';
// import 'package:womensafety/womensafetyofficer/viewrule.dart';
// import 'addmotivation.dart';
// import 'addrule.dart';
// import 'changepassword.dart';
//
// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: womenhome(),
//   ));
// }
//
// // Modern Color Palette
// class AppColors {
//   static const primary = Color(0xFF4F46E5); // Indigo
//   static const primaryDark = Color(0xFF4338CA);
//   static const primaryLight = Color(0xFFA5B4FC);
//   static const secondary = Color(0xFF06B6D4); // Cyan
//   static const accent = Color(0xFFF43F5E); // Rose
//   static const background = Color(0xFFF8FAFC);
//   static const surface = Color(0xFFFFFFFF);
//   static const text = Color(0xFF1E293B);
//   static const textLight = Color(0xFF64748B);
//   static const success = Color(0xFF10B981);
//   static const warning = Color(0xFFF59E0B);
//   static const info = Color(0xFF3B82F6);
// }
//
// class womenhome extends StatefulWidget {
//   const womenhome({super.key});
//
//   @override
//   State<womenhome> createState() => _womenhomeState();
// }
//
// class _womenhomeState extends State<womenhome> with TickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//   int _selectedIndex = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );
//
//     _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
//     );
//
//     _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
//     );
//
//     _animationController.forward();
//   }
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               AppColors.background,
//               Color(0xFFF1F5F9),
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             children: [
//               _buildHeader(),
//               Expanded(
//                 child: FadeTransition(
//                   opacity: _fadeAnimation,
//                   child: SlideTransition(
//                     position: _slideAnimation,
//                     child: SingleChildScrollView(
//                       physics: const BouncingScrollPhysics(),
//                       padding: const EdgeInsets.all(20),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildWelcomeCard(),
//                           const SizedBox(height: 24),
//                           _buildStatsGrid(),
//                           const SizedBox(height: 32),
//                           _buildSectionHeader('Quick Actions', Icons.dashboard_outlined),
//                           const SizedBox(height: 16),
//                           _buildActionGrid(),
//                           const SizedBox(height: 24),
//                           _buildSectionHeader('Recent Activity', Icons.history_outlined),
//                           const SizedBox(height: 12),
//                           _buildRecentActivity(),
//                           const SizedBox(height: 32),
//                         ],
//                       ),
//                     ),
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
//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 40,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [AppColors.primary, AppColors.secondary],
//                   ),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Center(
//                   child: Icon(Icons.shield, color: Colors.white, size: 22),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               const Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Safety Shield',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.text,
//                     ),
//                   ),
//                   Text(
//                     'Officer Dashboard',
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: AppColors.textLight,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           Container(
//             width: 44,
//             height: 44,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.05),
//                   blurRadius: 10,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: IconButton(
//               icon: const Icon(Icons.notifications_none_outlined, color: AppColors.text),
//               onPressed: () {},
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildWelcomeCard() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [AppColors.primary, AppColors.secondary],
//         ),
//         borderRadius: BorderRadius.circular(24),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primary.withOpacity(0.3),
//             blurRadius: 20,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'Welcome back,',
//                   style: TextStyle(
//                     color: Colors.white70,
//                     fontSize: 14,
//                     letterSpacing: 0.5,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 const Text(
//                   'Officer Singh',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: const Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(Icons.brightness_1, color: Colors.greenAccent, size: 10),
//                       SizedBox(width: 6),
//                       Text(
//                         'Active Duty',
//                         style: TextStyle(color: Colors.white, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             width: 80,
//             height: 80,
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.2),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(Icons.verified_user, color: Colors.white, size: 40),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildStatsGrid() {
//     final stats = [
//       _StatData('Total Users', '1,284', Icons.people, AppColors.primary),
//       _StatData('Active Cases', '23', Icons.gavel, AppColors.warning),
//       _StatData('Resolved', '187', Icons.check_circle, AppColors.success),
//       _StatData('Response Rate', '98%', Icons.trending_up, AppColors.info),
//     ];
//
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         crossAxisSpacing: 16,
//         mainAxisSpacing: 16,
//         childAspectRatio: 1.5,
//       ),
//       itemCount: stats.length,
//       itemBuilder: (context, index) {
//         final stat = stats[index];
//         return _StatCard(stat: stat);
//       },
//     );
//   }
//
//   Widget _buildSectionHeader(String title, IconData icon) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: AppColors.primary.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Icon(icon, color: AppColors.primary, size: 20),
//         ),
//         const SizedBox(width: 12),
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: AppColors.text,
//           ),
//         ),
//         const Spacer(),
//         TextButton(
//           onPressed: () {},
//           child: const Text(
//             'View All',
//             style: TextStyle(color: AppColors.primary),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildActionGrid() {
//     final actions = [
//       _ActionData('View Profile', Icons.person, AppColors.primary, () => Navigator.push(context, _route(womenviewprofilePage(title: '')))),
//       _ActionData('Add Rule', Icons.add_circle, AppColors.success, () => Navigator.push(context, _route(addrule(title: '')))),
//       _ActionData('View Rules', Icons.gavel, AppColors.warning, () => Navigator.push(context, _route(view_rule(title: '')))),
//       _ActionData('Add Motivation', Icons.favorite, AppColors.accent, () => Navigator.push(context, _route(addmotivation(title: '')))),
//       _ActionData('View Motivation', Icons.auto_stories, AppColors.info, () => Navigator.push(context, _route(view_motivation(title: '')))),
//       _ActionData('View Users', Icons.group, AppColors.secondary, () => Navigator.push(context, _route(womenview_users(title: '')))),
//       _ActionData('Change Password', Icons.lock, AppColors.primary, () => Navigator.push(context, _route(womenchangepassword(title: '')))),
//       _ActionData('Logout', Icons.logout, Colors.red, () => Navigator.pushReplacement(context, _route(login(title: '')))),
//     ];
//
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         crossAxisSpacing: 16,
//         mainAxisSpacing: 16,
//         childAspectRatio: 1.1,
//       ),
//       itemCount: actions.length,
//       itemBuilder: (context, index) {
//         final action = actions[index];
//         return _ModernActionCard(action: action, index: index);
//       },
//     );
//   }
//
//   Widget _buildRecentActivity() {
//     final activities = [
//       _ActivityData('New user registered', '2 minutes ago', Icons.person_add, AppColors.success),
//       _ActivityData('Case #234 resolved', '1 hour ago', Icons.check_circle, AppColors.success),
//       _ActivityData('New rule added', '3 hours ago', Icons.gavel, AppColors.info),
//       _ActivityData('Motivation post published', '5 hours ago', Icons.favorite, AppColors.accent),
//     ];
//
//     return ListView.separated(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: activities.length,
//       separatorBuilder: (context, index) => const Divider(height: 1),
//       itemBuilder: (context, index) {
//         final activity = activities[index];
//         return _ActivityTile(activity: activity);
//       },
//     );
//   }
//
//   Route _route(Widget page) => PageRouteBuilder(
//     pageBuilder: (_, __, ___) => page,
//     transitionDuration: const Duration(milliseconds: 400),
//     transitionsBuilder: (_, a, __, child) => FadeTransition(
//       opacity: a,
//       child: SlideTransition(
//         position: Tween<Offset>(begin: const Offset(0.02, 0), end: Offset.zero).animate(a),
//         child: child,
//       ),
//     ),
//   );
// }
//
// // Supporting Widgets
// class _StatData {
//   final String label, value;
//   final IconData icon;
//   final Color color;
//   _StatData(this.label, this.value, this.icon, this.color);
// }
//
// class _StatCard extends StatelessWidget {
//   final _StatData stat;
//   const _StatCard({required this.stat});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: stat.color.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(stat.icon, color: stat.color, size: 20),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             stat.value,
//             style: const TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: AppColors.text,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             stat.label,
//             style: const TextStyle(
//               fontSize: 12,
//               color: AppColors.textLight,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _ActionData {
//   final String title;
//   final IconData icon;
//   final Color color;
//   final VoidCallback onTap;
//   _ActionData(this.title, this.icon, this.color, this.onTap);
// }
//
// class _ModernActionCard extends StatelessWidget {
//   final _ActionData action;
//   final int index;
//   const _ModernActionCard({required this.action, required this.index});
//
//   @override
//   Widget build(BuildContext context) {
//     return TweenAnimationBuilder<double>(
//       tween: Tween(begin: 0.0, end: 1.0),
//       duration: Duration(milliseconds: 400 + (index * 50)),
//       curve: Curves.easeOutBack,
//       builder: (context, value, child) {
//         return Transform.scale(
//           scale: value,
//           child: Opacity(opacity: value, child: child),
//         );
//       },
//       child: GestureDetector(
//         onTap: action.onTap,
//         child: Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(20),
//             boxShadow: [
//               BoxShadow(
//                 color: action.color.withOpacity(0.1),
//                 blurRadius: 15,
//                 offset: const Offset(0, 5),
//               ),
//             ],
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                 width: 60,
//                 height: 60,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                     colors: [action.color, action.color.withOpacity(0.7)],
//                   ),
//                   borderRadius: BorderRadius.circular(18),
//                   boxShadow: [
//                     BoxShadow(
//                       color: action.color.withOpacity(0.3),
//                       blurRadius: 10,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Icon(action.icon, color: Colors.white, size: 28),
//               ),
//               const SizedBox(height: 12),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 12),
//                 child: Text(
//                   action.title,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.text,
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _ActivityData {
//   final String title, time;
//   final IconData icon;
//   final Color color;
//   _ActivityData(this.title, this.time, this.icon, this.color);
// }
//
// class _ActivityTile extends StatelessWidget {
//   final _ActivityData activity;
//   const _ActivityTile({required this.activity});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       child: Row(
//         children: [
//           Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               color: activity.color.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(activity.icon, color: activity.color, size: 20),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   activity.title,
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.text,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   activity.time,
//                   style: const TextStyle(
//                     fontSize: 12,
//                     color: AppColors.textLight,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             width: 8,
//             height: 8,
//             decoration: BoxDecoration(
//               color: activity.color,
//               shape: BoxShape.circle,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:womensafety/login.dart';
import 'package:womensafety/womensafetyofficer/view_users.dart';
import 'package:womensafety/womensafetyofficer/viewmotivation.dart';
import 'package:womensafety/womensafetyofficer/viewprofile.dart';
import 'package:womensafety/womensafetyofficer/viewrule.dart';
import 'addmotivation.dart';
import 'addrule.dart';
import 'changepassword.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: womenhome(),
  ));
}

// Professional & Elegant Color Palette
class AppColors {
  static const primary = Color(0xFF1E3A8A); // Deep Indigo
  static const primaryDark = Color(0xFF0F2B6D);
  static const primaryLight = Color(0xFF558B2F);
  static const secondary = Color(0xFF0891B2); // Teal
  static const accent = Color(0xFFBE123C); // Deep Rose
  static const background = Color(0xFFF0F4F8);
  static const surface = Color(0xFFFFFFFF);
  static const text = Color(0xFF0F172A);
  static const textLight = Color(0xFF475569);
  static const success = Color(0xFF059669);
  static const warning = Color(0xFFD97706);
  static const info = Color(0xFF2563EB);
  static const divider = Color(0xFFE2E8F0);
}

class womenhome extends StatefulWidget {
  const womenhome({super.key});

  @override
  State<womenhome> createState() => _womenhomeState();
}

class _womenhomeState extends State<womenhome>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  String name = "";
  String dob = "";
  String email = "";
  String phone = "";
  String place = "";
  String post = "";
  String state = "";
  String city = "";
  String pin = "";
  String district = "";
  String qualification = "";
  String photo = "";

  Future<void> _loadProfileData() async {
    

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String img = sh.getString('img_url').toString();

      final urls = Uri.parse('$url/womenviewprofile_post/');
      final response = await http.post(urls, body: {'lid': lid});

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          setState(() {
            name = jsonDecode(response.body)['name'].toString();
            dob = jsonDecode(response.body)['dob'].toString();
            state = jsonDecode(response.body)['state'].toString();
            email = jsonDecode(response.body)['email'].toString();
            phone = jsonDecode(response.body)['phone'].toString();
            place = jsonDecode(response.body)['place'].toString();
            city = jsonDecode(response.body)['city'].toString();
            qualification = jsonDecode(response.body)['qualification'].toString();
            post = jsonDecode(response.body)['post'].toString();
            pin = jsonDecode(response.body)['pincode'].toString();
            district = jsonDecode(response.body)['district'].toString();
            photo = img + jsonDecode(response.body)['image'].toString();
            
          });
        } else {
          Fluttertoast.showToast(msg: 'Profile not found');
         
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            children: [
              // Header
              _buildHeader(),
              // Main Content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Welcome Section
                      _buildWelcomeSection(),
                      const SizedBox(height: 32),
                      // Key Metrics Row
                      _buildKeyMetrics(),
                      const SizedBox(height: 32),
                      // Action Modules Title
                      _buildSectionTitle(
                        'Management Modules',
                        Icons.grid_view_rounded,
                      ),
                      const SizedBox(height: 20),
                      // Action Grid
                      _buildActionGrid(),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(Icons.shield_rounded, color: Colors.white, size: 24),
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SafetyShield',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                      letterSpacing: -0.3,
                    ),
                  ),
                  Text(
                    'Officer Command Center',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textLight,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ],
          ),

        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOutCubic,
      builder: (context, double opacity, child) {
        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - opacity)),
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary,
              AppColors.secondary,
              AppColors.primary.withOpacity(0.9),
            ],
            stops: const [0, 0.5, 1],
          ),
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              blurRadius: 30,
              offset: const Offset(0, 10),
              spreadRadius: -2,
            ),
            BoxShadow(
              color: AppColors.secondary.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 5),
            ),
          ],
          border: Border.all(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.sunny,
                          color: Colors.white.withOpacity(0.9),
                          size: 14,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _getGreeting(),
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Welcome back,',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                      shadows: [
                        Shadow(
                          blurRadius: 4,
                          color: Colors.black.withOpacity(0.1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                      shadows: [
                        Shadow(
                          blurRadius: 8,
                          color: Colors.black.withOpacity(0.15),
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.white.withOpacity(0.25),
                          Colors.white.withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 0.5,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 1000),
                          child: Icon(
                            Icons.circle,
                            color: Colors.greenAccent.shade400,
                            size: 10,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Active Duty · Online',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.3),
                    Colors.white.withOpacity(0.1),
                  ],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: ClipOval(
                child: Image.network(
                  photo,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: AppColors.primary.withOpacity(0.3),
                      child: Icon(
                        Icons.person,
                        color: Colors.white.withOpacity(0.6),
                        size: 40,
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: SizedBox(
                        width: 30,
                        height: 30,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white.withOpacity(0.6),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  Widget _buildKeyMetrics() {
    return Row(
      children: [
        // Expanded(
        //   child: _MetricCard(
        //     label: 'Total Users',
        //     value: '1,284',
        //     icon: Icons.people_rounded,
        //     color: AppColors.primary,
        //     change: '+12%',
        //   ),
        // ),
        // Expanded(
        //   child: _MetricCard(
        //     label: 'Active Cases',
        //     value: '23',
        //     icon: Icons.assignment_rounded,
        //     color: AppColors.warning,
        //     change: '+2',
        //   ),
        // ),
        // Expanded(
        //   child: _MetricCard(
        //     label: 'Resolved',
        //     value: '187',
        //     icon: Icons.check_circle_rounded,
        //     color: AppColors.success,
        //     change: '+18',
        //   ),
        // ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildActionGrid() {
    final actions = [
      _ActionData('Profile', Icons.person_rounded, AppColors.primary,
              () => Navigator.push(context, _route(WomenViewProfilePage(title: '')))),
      _ActionData('Add Rule', Icons.add_rounded, AppColors.success,
              () => Navigator.push(context, _route(AddRule(title: '')))),
      _ActionData('View Rules', Icons.gavel_rounded, AppColors.warning,
              () => Navigator.push(context, _route(ViewRulePage(title: '')))),
      _ActionData('Add Motivation', Icons.favorite_rounded, AppColors.accent,
              () => Navigator.push(context, _route(AddMotivation(title: '')))),
      _ActionData('View Motivation', Icons.auto_stories_rounded, AppColors.info,
              () => Navigator.push(context, _route(ViewMotivationPage(title: '')))),
      _ActionData('Manage Users', Icons.group_rounded, AppColors.secondary,
              () => Navigator.push(context, _route(WomenViewUsers(title: '')))),
      _ActionData('Security', Icons.lock_rounded, AppColors.primaryLight,
              () => Navigator.push(context, _route(WomenChangePassword(title: '')))),
      _ActionData('Log out', Icons.logout_rounded, AppColors.textLight,
              () => Navigator.pushReplacement(context, _route(login(title: '')))),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        final action = actions[index];
        return _ModernModuleCard(
          action: action,
          index: index,
        );
      },
    );
  }

  Widget _buildRecentActivityList() {
    final activities = [
      _ActivityData(
        'New user registration',
        '2 minutes ago',
        Icons.person_add_rounded,
        AppColors.success,
        'Completed',
      ),
      _ActivityData(
        'Case #234 resolved successfully',
        '1 hour ago',
        Icons.check_circle_rounded,
        AppColors.success,
        'Resolved',
      ),
      _ActivityData(
        'New safety guideline added',
        '3 hours ago',
        Icons.gavel_rounded,
        AppColors.info,
        'Published',
      ),
      _ActivityData(
        'Motivation post published',
        '5 hours ago',
        Icons.favorite_rounded,
        AppColors.accent,
        'Live',
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(4),
        itemCount: activities.length,
        separatorBuilder: (context, index) => const Divider(
          height: 1,
          color: AppColors.divider,
        ),
        itemBuilder: (context, index) {
          final activity = activities[index];
          return _ModernActivityTile(activity: activity);
        },
      ),
    );
  }

  Route _route(Widget page) => PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionDuration: const Duration(milliseconds: 350),
    transitionsBuilder: (_, a, __, child) => FadeTransition(
      opacity: a,
      child: SlideTransition(
        position:
        Tween<Offset>(begin: const Offset(0.02, 0), end: Offset.zero)
            .animate(a),
        child: child,
      ),
    ),
  );
}

// ========== Supporting Widgets ==========

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final String change;

  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.change,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 18),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  change,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textLight,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionData {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  _ActionData(this.title, this.icon, this.color, this.onTap);
}

class _ModernModuleCard extends StatelessWidget {
  final _ActionData action;
  final int index;

  const _ModernModuleCard({required this.action, required this.index});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 40)),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(opacity: value, child: child),
        );
      },
      child: GestureDetector(
        onTap: action.onTap,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [action.color, action.color.withOpacity(0.8)],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: action.color.withOpacity(0.25),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(action.icon, color: Colors.white, size: 26),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  action.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                    letterSpacing: -0.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActivityData {
  final String title;
  final String time;
  final IconData icon;
  final Color color;
  final String status;

  _ActivityData(this.title, this.time, this.icon, this.color, this.status);
}

class _ModernActivityTile extends StatelessWidget {
  final _ActivityData activity;

  const _ModernActivityTile({required this.activity});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: activity.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(activity.icon, color: activity.color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  activity.time,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: activity.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              activity.status,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: activity.color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}