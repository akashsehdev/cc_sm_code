// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:url_launcher/url_launcher.dart';

// class UploadListScreen extends StatelessWidget {
//   final uploads = FirebaseFirestore.instance
//       .collection("uploads")
//       .orderBy("createdAt", descending: true);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Uploaded Videos")),

//       body: StreamBuilder(
//         stream: uploads.snapshots(),

//         builder: (context, snapshot) {
//           if (!snapshot.hasData) {
//             return Center(child: CircularProgressIndicator());
//           }

//           final docs = snapshot.data!.docs;

//           return ListView.builder(
//             itemCount: docs.length,

//             itemBuilder: (context, index) {
//               final data = docs[index];

//               return ListTile(
//                 leading: Icon(Icons.video_file),

//                 title: Text(data["fileName"]),

//                 subtitle: Text(
//                   "Stall: ${data["stall"]}\nInsta: ${data["insta"]}",
//                 ),

//                 trailing: IconButton(
//                   icon: Icon(Icons.open_in_new),

//                   onPressed: () {
//                     launchUrl(Uri.parse(data["videoUrl"]));
//                   },
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';

class UploadListScreen extends StatelessWidget {
  final uploads = FirebaseFirestore.instance
      .collection("uploads")
      .orderBy("createdAt", descending: true);

  openVideo(String url) async {
    await launchUrl(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Uploaded Videos"), centerTitle: true),

      body: StreamBuilder(
        stream: uploads.snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return Center(child: Text("No uploads yet"));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: docs.length,

            itemBuilder: (context, index) {
              final data = docs[index];

              return Card(
                elevation: 3,
                margin: EdgeInsets.only(bottom: 16),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Padding(
                  padding: EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      /// VIDEO NAME
                      Text(
                        data["fileName"],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      /// STALL INFO
                      Row(
                        children: [
                          Icon(Icons.store, size: 18, color: Colors.grey),

                          SizedBox(width: 6),

                          Text(
                            data["stall"],
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                        ],
                      ),

                      SizedBox(height: 6),

                      /// INSTAGRAM
                      Row(
                        children: [
                          Icon(Icons.camera_alt, size: 18, color: Colors.grey),

                          SizedBox(width: 6),

                          Text(
                            data["insta"],
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                        ],
                      ),

                      SizedBox(height: 12),

                      /// ACTION BUTTONS
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          ElevatedButton.icon(
                            icon: Icon(Icons.play_arrow),
                            label: Text("Open"),
                            onPressed: () {
                              openVideo(data["videoUrl"]);
                            },
                          ),

                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),

                            onPressed: () async {
                              await FirebaseFirestore.instance
                                  .collection("uploads")
                                  .doc(data.id)
                                  .delete();
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
