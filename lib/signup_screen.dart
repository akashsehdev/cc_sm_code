import 'package:cc_sm_app/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController insta = TextEditingController();

  String role = "volunteer";

  // signup() async {
  //   UserCredential user = await FirebaseAuth.instance
  //       .createUserWithEmailAndPassword(
  //         email: email.text,
  //         password: password.text,
  //       );

  //   await FirebaseFirestore.instance
  //       .collection("members")
  //       .doc(user.user!.uid)
  //       .set({
  //         "name": name.text,
  //         "email": email.text,
  //         "instagram": insta.text,
  //         "createdAt": DateTime.now(),
  //       });

  //   Navigator.pushReplacement(
  //     context,
  //     MaterialPageRoute(builder: (_) => LoginScreen()),
  //   );
  // }

  signup() async {
    UserCredential user = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: email.text,
          password: password.text,
        );

    await FirebaseFirestore.instance
        .collection("members")
        .doc(user.user!.uid)
        .set({
          "name": name.text,
          "email": email.text,
          "instagram": insta.text,
          "role": role,
          "createdAt": DateTime.now(),
        });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup")),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: name,
              decoration: InputDecoration(labelText: "Name"),
            ),

            TextField(
              controller: email,
              decoration: InputDecoration(labelText: "Email"),
            ),

            TextField(
              controller: password,
              decoration: InputDecoration(labelText: "Password"),
            ),

            TextField(
              controller: insta,
              decoration: InputDecoration(labelText: "Instagram Handle"),
            ),

            DropdownButtonFormField(
              value: role,
              items: [
                DropdownMenuItem(value: "admin", child: Text("Admin")),
                DropdownMenuItem(value: "volunteer", child: Text("Volunteer")),
              ],
              onChanged: (value) {
                setState(() {
                  role = value!;
                });
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: signup, child: Text("Create Account")),
          ],
        ),
      ),
    );
  }
}
