import 'package:cc_sm_app/main_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'admin/admin_dashboard.dart';
import 'dashboard.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  // login() async {
  //   try {
  //     UserCredential user = await FirebaseAuth.instance
  //         .signInWithEmailAndPassword(
  //           email: email.text,
  //           password: password.text,
  //         );

  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     await prefs.setString("uid", user.user!.uid);

  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (_) => Dashboard()),
  //     );
  //   } catch (e) {
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text(e.toString())));
  //   }
  // }
  login() async {
    try {
      UserCredential user = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: email.text,
            password: password.text,
          );

      var doc = await FirebaseFirestore.instance
          .collection("members")
          .doc(user.user!.uid)
          .get();

      String role = doc.data()?["role"] ?? "volunteer";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("uid", user.user!.uid);
      await prefs.setString("role", role);

      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (_) => MainScreen(role: role)),
      // );
      if (role == "admin") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => AdminDashboard()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => MainScreen(role: role)),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Team Login")),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: email,
              decoration: InputDecoration(labelText: "Email"),
            ),

            TextField(
              controller: password,
              decoration: InputDecoration(labelText: "Password"),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: login, child: Text("Login")),

            SizedBox(height: 20),

            TextButton(
              child: Text("Create Account"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SignupScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
