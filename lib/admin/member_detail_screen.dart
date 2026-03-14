import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MemberDetailScreen extends StatelessWidget {
  final String memberId;

  MemberDetailScreen(this.memberId);

  @override
  Widget build(BuildContext context) {
    final uploads = FirebaseFirestore.instance
        .collection("uploads")
        .where("userId", isEqualTo: memberId);

    return Scaffold(
      appBar: AppBar(title: Text("Member Details")),

      body: StreamBuilder(
        stream: uploads.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          var docs = snapshot.data!.docs;

          return Column(
            children: [
              Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  "Total Videos: ${docs.length}",
                  style: TextStyle(fontSize: 20),
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: docs.length,

                  itemBuilder: (context, i) {
                    var data = docs[i];

                    return ListTile(
                      title: Text(data["fileName"]),
                      subtitle: Text(data["stall"]),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
