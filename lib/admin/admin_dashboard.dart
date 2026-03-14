import 'package:cc_sm_app/admin/members_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminDashboard extends StatelessWidget {
  final members = FirebaseFirestore.instance.collection("members");
  final uploads = FirebaseFirestore.instance.collection("uploads");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Admin Dashboard"),
        actions: [
          IconButton(
            icon: Icon(Icons.people),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MembersListScreen()),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            StreamBuilder(
              stream: members.snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return CircularProgressIndicator();
                }

                int totalMembers = snapshot.data!.docs.length;

                return Card(
                  child: ListTile(
                    title: Text("Total Members"),
                    subtitle: Text("$totalMembers"),
                  ),
                );
              },
            ),

            SizedBox(height: 10),

            StreamBuilder(
              stream: uploads.snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return CircularProgressIndicator();
                }

                int totalUploads = snapshot.data!.docs.length;

                return Card(
                  child: ListTile(
                    title: Text("Total Videos Uploaded"),
                    subtitle: Text("$totalUploads"),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
