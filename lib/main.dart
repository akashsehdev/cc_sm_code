// import 'package:cc_sm_app/main_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'login_screen.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await Firebase.initializeApp();

//   SharedPreferences prefs = await SharedPreferences.getInstance();

//   String? uid = prefs.getString("uid");

//   runApp(MyApp(uid));
// }

// class MyApp extends StatelessWidget {
//   final String? uid;

//   const MyApp(this.uid, {super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       // home: uid == null ? LoginScreen() : Dashboard(),
//       home: uid == null ? LoginScreen() : MainScreen(role: "volunteer"),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'login_screen.dart';
// import 'main_screen.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await Firebase.initializeApp();

//   SharedPreferences prefs = await SharedPreferences.getInstance();

//   String? uid = prefs.getString("uid");
//   String? role = prefs.getString("role");

//   runApp(MyApp(uid, role));
// }

// class MyApp extends StatelessWidget {
//   final String? uid;
//   final String? role;

//   const MyApp(this.uid, this.role, {super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,

//       home: uid == null ? LoginScreen() : MainScreen(role: role ?? "volunteer"),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import 'main_screen.dart';
import 'admin/admin_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  SharedPreferences prefs = await SharedPreferences.getInstance();

  String? uid = prefs.getString("uid");
  String? role = prefs.getString("role");

  runApp(MyApp(uid, role));
}

class MyApp extends StatelessWidget {
  final String? uid;
  final String? role;

  const MyApp(this.uid, this.role, {super.key});

  @override
  Widget build(BuildContext context) {
    Widget startScreen;

    if (uid == null) {
      startScreen = LoginScreen();
    } else if (role == "admin") {
      startScreen = AdminDashboard();
    } else {
      startScreen = MainScreen(role: role ?? "volunteer");
    }

    return MaterialApp(debugShowCheckedModeBanner: false, home: startScreen);
  }
}
