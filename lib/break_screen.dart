import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BreakScreen extends StatefulWidget {
  @override
  _BreakScreenState createState() => _BreakScreenState();
}

class _BreakScreenState extends State<BreakScreen> {
  final uid = FirebaseAuth.instance.currentUser!.uid;

  startBreak() async {
    await FirebaseFirestore.instance.collection("breaks").add({
      "userId": uid,
      "startTime": DateTime.now(),
      "endTime": null,
      "durationMinutes": 0,
      "date": DateTime.now().toString().substring(0, 10),
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Break Started")));
  }

  endBreak() async {
    var snapshot = await FirebaseFirestore.instance
        .collection("breaks")
        .where("userId", isEqualTo: uid)
        .where("endTime", isEqualTo: null)
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("No active break")));
      return;
    }

    var doc = snapshot.docs.first;

    DateTime start = (doc["startTime"] as Timestamp).toDate();
    DateTime end = DateTime.now();

    int minutes = end.difference(start).inMinutes;

    await FirebaseFirestore.instance.collection("breaks").doc(doc.id).update({
      "endTime": end,
      "durationMinutes": minutes,
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Break Ended")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Break Manager")),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            ElevatedButton(child: Text("Start Break"), onPressed: startBreak),

            SizedBox(height: 20),

            ElevatedButton(child: Text("End Break"), onPressed: endBreak),

            SizedBox(height: 30),

            Text(
              "Break History",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("breaks")
                    .where("userId", isEqualTo: uid)
                    // .orderBy("startTime", descending: true)
                    .snapshots(),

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
                        title: Text("Break ${i + 1}"),

                        subtitle: Text(
                          "Duration: ${data["durationMinutes"]} min",
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
