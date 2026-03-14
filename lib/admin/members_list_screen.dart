import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'member_detail_screen.dart';

class MembersListScreen extends StatelessWidget {
  final members = FirebaseFirestore.instance.collection("members");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Members")),

      body: StreamBuilder(
        stream: members.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          var docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,

            itemBuilder: (context, i) {
              var data = docs[i];

              return ListTile(
                title: Text(data["name"]),
                subtitle: Text(data["instagram"]),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MemberDetailScreen(data.id),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
