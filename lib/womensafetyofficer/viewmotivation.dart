// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:url_launcher/url_launcher.dart';
// import 'package:womensafety/womensafetyofficer/editmotivation.dart';
// import 'package:womensafety/womensafetyofficer/womenhome.dart';
//
// import 'newhome.dart';
//
// void main() {
//   runApp(const viewmotivation());
// }
//
// class viewmotivation extends StatelessWidget {
//   const viewmotivation({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: view_motivation(title: 'View Users'),
//     );
//   }
// }
//
// class view_motivation extends StatefulWidget {
//   const view_motivation({super.key, required this.title});
//   final String title;
//
//   @override
//   State<view_motivation> createState() => _view_motivationState();
// }
//
// class _view_motivationState extends State<view_motivation> {
//   List<Map<String, dynamic>> users = [];
//   List<Map<String, dynamic>> filteredUsers = [];
//   List<String> nameSuggestions = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewUsers("");
//   }
//
//   Future<void> viewUsers(String searchValue) async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String img = sh.getString('img_url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//       String apiUrl = '$urls/womenviewmotivation_get/';
//
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'lid':lid
//       });
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'],
//             'title': item['title'],
//             'discription': item['discription'],
//             'video': img + item['video'],
//           });
//         }
//         setState(() {
//           users = tempList;
//           filteredUsers = tempList
//               .where((user) =>
//               user['title']
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchValue.toLowerCase()))
//               .toList();
//           nameSuggestions = users.map((e) => e['title'].toString()).toSet().toList();
//         });
//       }
//     } catch (e) {
//       print("Error fetching users: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//         onWillPop: () async {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => const womenhome()),
//       );
//       return false; // Prevent default pop
//     },
//     child:Scaffold(
//       appBar: AppBar(
//         backgroundColor: Color.fromARGB(255, 232, 177, 61),
//         title: Text('Search by name'),
//         // suggestions: nameSuggestions,
//         // onSearch: (value) {
//         //   setState(() {
//         //     filteredUsers = users
//         //         .where((user) => user['name']
//         //         .toString()
//         //         .toLowerCase()
//         //         .contains(value.toLowerCase()))
//         //         .toList();
//         //   });
//         // },
//       ),
//       body: ListView.builder(
//         shrinkWrap: true,
//         physics: BouncingScrollPhysics(),
//         itemCount: filteredUsers.length,
//         itemBuilder: (context, index) {
//           final user = filteredUsers[index];
//           return Card(
//             margin: const EdgeInsets.all(10),
//             elevation: 5,
//             child: ListTile(
//               // leading: CircleAvatar(
//               //   backgroundImage: NetworkImage(user['photo']),
//               //   radius: 30,
//               // ),
//               title: Text(user['title'], style: TextStyle(fontWeight: FontWeight.bold)),
//               subtitle: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("discription: ${user['discription']}"),
//                   ElevatedButton(child: Text("Watch Video",style:TextStyle(color:Colors.deepPurple)),
//                       onPressed: () async {
//                         final Uri _url = Uri.parse(user['video']);
//                         if (!await launchUrl(_url,
//                             mode: LaunchMode.externalApplication)) {
//                           throw Exception('Could not launch $_url');
//                         }
//                       }),
//                   ElevatedButton(onPressed: ()async{
//                     SharedPreferences sh=await SharedPreferences.getInstance();
//                     sh.setString('mid', user['id'].toString());
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => const EditMotivation(title: '')),
//                     );
//                   }, child: Text('Edit')),
//                   ElevatedButton(onPressed: ()async{
//                     SharedPreferences sh=await SharedPreferences.getInstance();
//                     String? url = sh.getString('url');
//                     String? lid = sh.getString('lid');
//
//                     if (url == null) {
//                       Fluttertoast.showToast(msg: "Server URL not found.");
//                       return;
//                     }
//
//                     final uri = Uri.parse('$url/delete_motivation/');
//                     var request = http.MultipartRequest('POST', uri);
//
//                     request.fields['mid'] = user['id'].toString();
//
//                     try {
//                       var response = await request.send();
//                       var respStr = await response.stream.bytesToString();
//                       var data = jsonDecode(respStr);
//
//                       if (response.statusCode == 200 && data['status'] == 'ok') {
//                         Fluttertoast.showToast(msg: "Deleted successfully.");
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => const viewmotivation()),
//                         );
//                       } else {
//                         Fluttertoast.showToast(msg: "Submission failed.");
//                       }
//                     } catch (e) {
//                       Fluttertoast.showToast(msg: "Error: $e");
//                     }
//                   }, child: Text('Delete')),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     ));
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:womensafety/womensafetyofficer/editmotivation.dart';
import 'package:womensafety/womensafetyofficer/womenhome.dart';

import 'newhome.dart';

void main() {
  runApp(const ViewMotivation());
}

// Professional Color Palette
class AppColors {
  static const primary = Color(0xFF2563EB); // Deep Purple
  static const primaryDark = Color(0xFF2563EB);
  static const primaryLight = Color(0xFFB87DC6);
  static const secondary = Color(0xFF1E3A8A); // Rose
  static const accent = Color(0xFF00ACC1); // Teal
  static const background = Color(0xFFF8F9FA);
  static const surface = Color(0xFFFFFFFF);
  static const text = Color(0xFF2C3E50);
  static const textLight = Color(0xFF7F8C8D);
  static const success = Color(0xFF27AE60);
  static const error = Color(0xFFE74C3C);
  static const warning = Color(0xFFF39C12);
  static const info = Color(0xFF3498DB);
  static const border = Color(0xFFE0E0E0);
}

class ViewMotivation extends StatelessWidget {
  const ViewMotivation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ViewMotivationPage(title: 'Motivational Content'),
    );
  }
}

class ViewMotivationPage extends StatefulWidget {
  const ViewMotivationPage({super.key, required this.title});
  final String title;

  @override
  State<ViewMotivationPage> createState() => _ViewMotivationPageState();
}

class _ViewMotivationPageState extends State<ViewMotivationPage> {
  List<Map<String, dynamic>> motivations = [];
  List<Map<String, dynamic>> filteredMotivations = [];
  TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;
  String _selectedFilter = 'All';

  final List<String> _filters = ['All', 'Recent', 'Popular'];

  @override
  void initState() {
    super.initState();
    viewMotivations("");
  }

  Future<void> viewMotivations(String searchValue) async {
    setState(() => _isLoading = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String img = sh.getString('img_url') ?? '';
      String lid = sh.getString('lid') ?? '';
      String apiUrl = '$urls/womenviewmotivation_get/';

      var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id': item['id'],
            'title': item['title'],
            'discription': item['discription'],
            'video': img + item['video'],
          });
        }
        setState(() {
          motivations = tempList;
          filteredMotivations = tempList
              .where((motivation) => motivation['title']
              .toString()
              .toLowerCase()
              .contains(searchValue.toLowerCase()))
              .toList();
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      print("Error fetching motivations: $e");
      setState(() => _isLoading = false);
      Fluttertoast.showToast(
        msg: "Error loading content",
        backgroundColor: AppColors.error,
        textColor: Colors.white,
      );
    }
  }

  void _searchMotivations(String query) {
    setState(() {
      filteredMotivations = motivations
          .where((motivation) => motivation['title']
          .toString()
          .toLowerCase()
          .contains(query.toLowerCase()))
          .toList();
    });
  }

  Future<void> _deleteMotivation(Map<String, dynamic> motivation) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Motivation'),
        content: Text('Are you sure you want to delete "${motivation['title']}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);

              SharedPreferences sh = await SharedPreferences.getInstance();
              String? url = sh.getString('url');

              if (url == null) {
                Fluttertoast.showToast(msg: "Server URL not found.");
                return;
              }

              final uri = Uri.parse('$url/delete_motivation/');
              var request = http.MultipartRequest('POST', uri);
              request.fields['mid'] = motivation['id'].toString();

              try {
                var response = await request.send();
                var respStr = await response.stream.bytesToString();
                var data = jsonDecode(respStr);

                if (response.statusCode == 200 && data['status'] == 'ok') {
                  Fluttertoast.showToast(
                    msg: "Motivation deleted successfully",
                    backgroundColor: AppColors.success,
                    textColor: Colors.white,
                  );
                  await viewMotivations("");
                } else {
                  Fluttertoast.showToast(msg: "Deletion failed");
                }
              } catch (e) {
                Fluttertoast.showToast(msg: "Error: $e");
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showMotivationDetails(Map<String, dynamic> motivation) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) => _buildDetailsSheet(motivation, scrollController),
      ),
    );
  }

  Widget _buildDetailsSheet(Map<String, dynamic> motivation, ScrollController scrollController) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.auto_stories, color: Colors.white, size: 40),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              motivation['title'],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.info.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Motivational Content',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.info,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              controller: scrollController,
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
                Text(
                  motivation['discription'],
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textLight,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Preview',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.play_circle_filled, size: 60, color: AppColors.primary),
                        const SizedBox(height: 8),
                        Text(
                          'Tap to watch video',
                          style: TextStyle(color: AppColors.textLight),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final Uri _url = Uri.parse(motivation['video']);
                    if (!await launchUrl(_url, mode: LaunchMode.externalApplication)) {
                      throw Exception('Could not launch $_url');
                    }
                  },
                  icon: const Icon(Icons.play_arrow, size: 20),
                  label: const Text('Watch Video'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close, size: 20),
            label: const Text('Close'),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textLight,
            ),
          ),
        ],
      ),
    );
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
        body: Column(
          children: [
            _buildSearchBar(),
            _buildStatsBar(),
            Expanded(
              child: _isLoading ? _buildLoadingIndicator() : _buildMotivationsList(),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        'Motivational Content',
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

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _searchMotivations,
        decoration: InputDecoration(
          hintText: 'Search by title...',
          hintStyle: const TextStyle(color: AppColors.textLight),
          prefixIcon: const Icon(Icons.search, color: AppColors.primary),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.clear, color: AppColors.textLight),
            onPressed: () {
              _searchController.clear();
              _searchMotivations('');
            },
          )
              : null,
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
          fillColor: AppColors.background,
        ),
      ),
    );
  }

  Widget _buildStatsBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(Icons.auto_stories, size: 16, color: AppColors.primary),
                const SizedBox(width: 6),
                Text(
                  '${filteredMotivations.length} Posts',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              ..._filters.map((filter) => Padding(
                padding: const EdgeInsets.only(left: 8),
                child: FilterChip(
                  label: Text(filter),
                  selected: _selectedFilter == filter,
                  onSelected: (selected) {
                    setState(() => _selectedFilter = filter);
                  },
                  selectedColor: AppColors.primary.withOpacity(0.2),
                  checkmarkColor: AppColors.primary,
                  backgroundColor: Colors.white,
                  side: BorderSide(color: AppColors.border),
                ),
              )),
            ],
          ),
        ],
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
            'Loading motivational content...',
            style: TextStyle(color: AppColors.textLight),
          ),
        ],
      ),
    );
  }

  Widget _buildMotivationsList() {
    if (filteredMotivations.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      physics: const BouncingScrollPhysics(),
      itemCount: filteredMotivations.length,
      itemBuilder: (context, index) {
        final motivation = filteredMotivations[index];
        return _buildMotivationCard(motivation);
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.auto_stories_outlined,
              size: 50,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'No Motivational Content',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Add new motivational posts to inspire others',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMotivationCard(Map<String, dynamic> motivation) {
    return GestureDetector(
      onTap: () => _showMotivationDetails(motivation),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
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
            // Video Thumbnail / Icon Section
            Container(
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primary, AppColors.secondary],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_circle_filled,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Tap to watch',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Content Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    motivation['title'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    motivation['discription'],
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textLight,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),
                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final Uri _url = Uri.parse(motivation['video']);
                            if (!await launchUrl(_url, mode: LaunchMode.externalApplication)) {
                              throw Exception('Could not launch $_url');
                            }
                          },
                          icon: const Icon(Icons.play_arrow, size: 18),
                          label: const Text(''),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            side: BorderSide(color: AppColors.primary.withOpacity(0.5)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            SharedPreferences sh = await SharedPreferences.getInstance();
                            sh.setString('mid', motivation['id'].toString());
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const EditMotivation(title: '')),
                            );
                          },
                          icon: const Icon(Icons.edit, size: 18),
                          label: const Text(''),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.info,
                            side: BorderSide(color: AppColors.info.withOpacity(0.5)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _deleteMotivation(motivation),
                          icon: const Icon(Icons.delete, size: 18),
                          label: const Text(''),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.error,
                            side: BorderSide(color: AppColors.error.withOpacity(0.5)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}