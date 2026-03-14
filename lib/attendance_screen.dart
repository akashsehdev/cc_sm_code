import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AttendanceScreen extends StatelessWidget {
  checkIn() {
    FirebaseFirestore.instance.collection("attendance").add({
      "userId": FirebaseAuth.instance.currentUser!.uid,
      "checkIn": DateTime.now(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Attendance")),

      body: Center(
        child: ElevatedButton(child: Text("Check In"), onPressed: checkIn),
      ),
    );
  }
}
