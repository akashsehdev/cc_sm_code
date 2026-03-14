// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'login_screen.dart';

// class ProfileScreen extends StatelessWidget {
//   logout(BuildContext context) async {
//     await FirebaseAuth.instance.signOut();

//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (_) => LoginScreen()),
//       (route) => false,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Profile")),

//       body: Center(
//         child: ElevatedButton(
//           child: Text("Logout"),
//           onPressed: () => logout(context),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  final uid = FirebaseAuth.instance.currentUser!.uid;

  logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile"), centerTitle: true),

      body: FutureBuilder(
        future: FirebaseFirestore.instance.collection("members").doc(uid).get(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          var data = snapshot.data!.data();

          return Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              children: [
                /// PROFILE ICON
                CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),

                SizedBox(height: 20),

                /// NAME
                Card(
                  child: ListTile(
                    leading: Icon(Icons.person),
                    title: Text(data?["name"] ?? ""),
                  ),
                ),

                /// EMAIL
                Card(
                  child: ListTile(
                    leading: Icon(Icons.email),
                    title: Text(data?["email"] ?? ""),
                  ),
                ),

                /// INSTAGRAM
                Card(
                  child: ListTile(
                    leading: Icon(Icons.camera_alt),
                    title: Text(data?["instagram"] ?? ""),
                  ),
                ),

                /// ROLE
                Card(
                  child: ListTile(
                    leading: Icon(Icons.verified_user),
                    title: Text("Role: ${data?["role"] ?? ""}"),
                  ),
                ),

                SizedBox(height: 30),

                /// LOGOUT
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: EdgeInsets.symmetric(vertical: 14),
                    ),

                    child: Text("Logout"),

                    onPressed: () => logout(context),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
