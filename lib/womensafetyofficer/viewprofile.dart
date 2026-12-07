// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const womenviewprofile());
// }
//
// class womenviewprofile extends StatelessWidget {
//   const womenviewprofile({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Profile',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const womenviewprofilePage(title: 'View Profile'),
//     );
//   }
// }
//
// class womenviewprofilePage extends StatefulWidget {
//   const womenviewprofilePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<womenviewprofilePage> createState() => _womenviewprofilePageState();
// }
//
// class _womenviewprofilePageState extends State<womenviewprofilePage> {
//
//   _womenviewprofilePageState()
//   {
//     _send_data();
//   }
//   @override
//   Widget build(BuildContext context) {
//
//
//
//     return WillPopScope(
//       onWillPop: () async{ return true; },
//       child: Scaffold(
//         appBar: AppBar(
//           leading: BackButton( ),
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           title: Text(widget.title),
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//
//
//               CircleAvatar(
//                 backgroundImage: NetworkImage(photo_),
//                 radius: 50,),
//               Column(
//                 children: [
//                   // Image(image: NetworkImage(photo_),height: 200,width: 200,),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                   child: Text(name_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(dob_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(phone_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(qualification_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(email_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(place_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(city_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(state_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(post_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(pin_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(district_),
//                   ),
//
//                 ],
//               ),
//
//
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//
//   String name_="";
//   String dob_="";
//   String email_="";
//   String phone_="";
//   String place_="";
//   String post_="";
//   String state_="";
//   String city_="";
//   String pin_="";
//   String district_="";
//   String qualification_="";
//   String photo_="";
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
//     final urls = Uri.parse('$url/womenviewprofile_post/');
//     try {
//       final response = await http.post(urls, body: {
//       'lid':lid
//
//
//
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//           String name=jsonDecode(response.body)['name'].toString();
//           String dob=jsonDecode(response.body)['dob'].toString();
//           String state=jsonDecode(response.body)['state'].toString();
//           String email=jsonDecode(response.body)['email'].toString();
//           String phone=jsonDecode(response.body)['phone'].toString();
//           String place=jsonDecode(response.body)['place'].toString();
//           String city=jsonDecode(response.body)['city'].toString();
//           String qualification=jsonDecode(response.body)['qualification'].toString();
//           String post=jsonDecode(response.body)['post'].toString();
//           String pin=jsonDecode(response.body)['pincode'].toString();
//           String district=jsonDecode(response.body)['district'].toString();
//           String photo=img+jsonDecode(response.body)['image'].toString();
//
//           setState(() {
//
//             name_= name;
//             dob_= dob;
//             state_= state;
//             email_= email;
//             phone_= phone;
//             place_= place;
//             post_= post;
//             city_= city;
//             district_= district;
//             pin_= pin;
//             qualification_= qualification;
//             photo_= photo;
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
// }


import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const WomenViewProfile());
}

// Professional Color Palette
class AppColors {
  static const primary = Color(0xFF1E3A8A); // Deep Purple
  static const primaryDark = Color(0xFF0F2B6D);
  static const primaryLight = Color(0xFFB87DC6);
  static const secondary = Color(0xFF3B82F6); // Rose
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

class WomenViewProfile extends StatelessWidget {
  const WomenViewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
      ),
      home: const WomenViewProfilePage(title: 'My Profile'),
    );
  }
}

class WomenViewProfilePage extends StatefulWidget {
  const WomenViewProfilePage({super.key, required this.title});

  final String title;

  @override
  State<WomenViewProfilePage> createState() => _WomenViewProfilePageState();
}

class _WomenViewProfilePageState extends State<WomenViewProfilePage> {
  bool _isLoading = true;
  bool _isEditing = false;

  // Profile data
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

  // Edit controllers
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _placeController;
  late TextEditingController _cityController;
  late TextEditingController _districtController;
  late TextEditingController _pinController;
  late TextEditingController _qualificationController;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _loadProfileData();
  }

  void _initializeControllers() {
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _placeController = TextEditingController();
    _cityController = TextEditingController();
    _districtController = TextEditingController();
    _pinController = TextEditingController();
    _qualificationController = TextEditingController();
  }

  Future<void> _loadProfileData() async {
    setState(() => _isLoading = true);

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

            // Update controllers
            _nameController.text = name;
            _phoneController.text = phone;
            _placeController.text = place;
            _cityController.text = city;
            _districtController.text = district;
            _pinController.text = pin;
            _qualificationController.text = qualification;

            _isLoading = false;
          });
        } else {
          Fluttertoast.showToast(msg: 'Profile not found');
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

  Future<void> _updateProfile() async {
    setState(() => _isLoading = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();

      final urls = Uri.parse('$url/womenupdateprofile_post/');
      final response = await http.post(urls, body: {
        'lid': lid,
        'name': _nameController.text,
        'phone': _phoneController.text,
        'place': _placeController.text,
        'city': _cityController.text,
        'district': _districtController.text,
        'pincode': _pinController.text,
        'qualification': _qualificationController.text,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          setState(() {
            name = _nameController.text;
            phone = _phoneController.text;
            place = _placeController.text;
            city = _cityController.text;
            district = _districtController.text;
            pin = _pinController.text;
            qualification = _qualificationController.text;
            _isEditing = false;
            _isLoading = false;
          });
          Fluttertoast.showToast(
            msg: "Profile updated successfully!",
            backgroundColor: AppColors.success,
            textColor: Colors.white,
          );
        } else {
          Fluttertoast.showToast(msg: "Update failed");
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

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _placeController.dispose();
    _cityController.dispose();
    _districtController.dispose();
    _pinController.dispose();
    _qualificationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => true,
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
        'My Profile',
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
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        if (!_isEditing)
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              setState(() => _isEditing = true);
            },
            tooltip: 'Edit Profile',
          ),
        if (_isEditing)
          TextButton(
            onPressed: () {
              setState(() => _isEditing = false);
              _loadProfileData();
            },
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.white),
            ),
          ),
      ],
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
            'Loading profile...',
            style: TextStyle(color: AppColors.textLight),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildProfileHeader(),
          const SizedBox(height: 24),
          _buildProfileInfo(),
          const SizedBox(height: 32),
          if (_isEditing) _buildUpdateButton(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.secondary],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 40),
          // Profile Image
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 70,
              backgroundColor: Colors.white,
              backgroundImage: photo.isNotEmpty ? NetworkImage(photo) : null,
              child: photo.isEmpty
                  ? const Icon(Icons.person, size: 70, color: AppColors.primary)
                  : null,
            ),
          ),
          const SizedBox(height: 16),
          // Name
          Text(
            name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          // Role Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shield, size: 16, color: Colors.white),
                SizedBox(width: 6),
                Text(
                  'Women Safety Officer',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildProfileInfo() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Personal Information Section
          _buildSectionHeader(Icons.person_outline, 'Personal Information'),
          const SizedBox(height: 16),

          _buildInfoRow(
            icon: Icons.email_outlined,
            label: 'Email Address',
            value: email,
            isEditable: false,
          ),
          _buildInfoRow(
            icon: Icons.cake_outlined,
            label: 'Date of Birth',
            value: dob,
            isEditable: false,
          ),
          _buildInfoRow(
            icon: Icons.phone_outlined,
            label: 'Phone Number',
            value: phone,
            isEditable: _isEditing,
            controller: _phoneController,
            keyboardType: TextInputType.phone,
          ),
          _buildInfoRow(
            icon: Icons.school_outlined,
            label: 'Qualification',
            value: qualification,
            isEditable: _isEditing,
            controller: _qualificationController,
          ),

          const SizedBox(height: 24),
          _buildSectionHeader(Icons.location_on_outlined, 'Address Information'),
          const SizedBox(height: 16),

          _buildInfoRow(
            icon: Icons.home_outlined,
            label: 'Place',
            value: place,
            isEditable: _isEditing,
            controller: _placeController,
          ),
          _buildInfoRow(
            icon: Icons.location_city,
            label: 'City',
            value: city,
            isEditable: _isEditing,
            controller: _cityController,
          ),
          _buildInfoRow(
            icon: Icons.map_outlined,
            label: 'District',
            value: district,
            isEditable: _isEditing,
            controller: _districtController,
          ),
          _buildInfoRow(
            icon: Icons.flag_outlined,
            label: 'State',
            value: state,
            isEditable: false,
          ),
          _buildInfoRow(
            icon: Icons.pin_drop_outlined,
            label: 'Post Office',
            value: post,
            isEditable: false,
          ),
          _buildInfoRow(
            icon: Icons.local_post_office_outlined,
            label: 'Pincode',
            value: pin,
            isEditable: _isEditing,
            controller: _pinController,
            keyboardType: TextInputType.number,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: AppColors.primary),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required bool isEditable,
    TextEditingController? controller,
    TextInputType? keyboardType,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 4),
                isEditable && controller != null
                    ? TextFormField(
                  controller: controller,
                  keyboardType: keyboardType,
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    hintText: 'Enter $label',
                    hintStyle: const TextStyle(fontSize: 14),
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.text,
                  ),
                )
                    : Text(
                  value.isEmpty ? 'Not provided' : value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.text,
                  ),
                ),
              ],
            ),
          ),
          if (!isEditable)
            Icon(Icons.verified, size: 16, color: AppColors.success),
        ],
      ),
    );
  }

  Widget _buildUpdateButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: _updateProfile,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 2,
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.save, size: 20),
              SizedBox(width: 8),
              Text(
                'Save Changes',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}