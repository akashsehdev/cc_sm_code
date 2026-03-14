

import 'package:cc_sm_app/dashboard.dart';
import 'package:cc_sm_app/upload_list_screen.dart';
import 'package:flutter/material.dart';

import 'upload_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  final String role;

  const MainScreen({required this.role});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;

  late List pages;
  late List<BottomNavigationBarItem> items;

  @override
  void initState() {
    super.initState();

    if (widget.role == "admin") {
      pages = [
        DashboardScreen(),
        UploadScreen(),
        UploadListScreen(),
        ProfileScreen(),
      ];

      items = [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard, color: Colors.black),
          label: "Dashboard",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: "Members"),
        BottomNavigationBarItem(
          icon: Icon(Icons.video_library),
          label: "Videos",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ];
    } else {
      pages = [
        DashboardScreen(),
        UploadScreen(),
        UploadListScreen(),
        ProfileScreen(),
      ];

      items = [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard),
          label: "Dashboard",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.upload), label: "Upload"),
        BottomNavigationBarItem(
          icon: Icon(Icons.video_library),
          label: "My Videos",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],

      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: index,
      //   onTap: (i) {
      //     setState(() {
      //       index = i;
      //     });
      //   },
      //   items: items,
      // ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (i) {
          setState(() {
            index = i;
          });
        },
        items: items,
      ),
    );
  }
}
