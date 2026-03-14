// import 'package:flutter/material.dart';
// import 'upload_screen.dart';

// class Dashboard extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Team Dashboard")),

//       body: Center(
//         child: ElevatedButton(
//           child: Text("Upload Video"),

//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => UploadScreen()),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// import 'package:cc_sm_app/login_screen.dart';
// import 'package:cc_sm_app/upload_list_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'upload_screen.dart';

// class Dashboard extends StatelessWidget {
//   final uploads = FirebaseFirestore.instance
//       .collection("uploads")
//       .orderBy("createdAt", descending: true);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Team Dashboard"),
//         // actions: [
//         //   IconButton(
//         //     icon: Icon(Icons.video_library),

//         //     onPressed: () {
//         //       Navigator.push(
//         //         context,
//         //         MaterialPageRoute(builder: (_) => UploadListScreen()),
//         //       );
//         //     },
//         //   ),
//         // ],
//         actions: [
//           IconButton(
//             icon: Icon(Icons.video_library),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => UploadListScreen()),
//               );
//             },
//           ),

//           IconButton(
//             icon: Icon(Icons.logout),
//             onPressed: () async {
//               SharedPreferences prefs = await SharedPreferences.getInstance();
//               await prefs.clear();

//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => LoginScreen()),
//                 (route) => false,
//               );
//             },
//           ),
//         ],
//       ),

//       body: Center(
//         child: ElevatedButton(
//           child: Text("Upload Video"),

//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => UploadScreen()),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:cc_sm_app/attendance_screen.dart';
import 'package:cc_sm_app/break_screen.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DashboardScreen extends StatelessWidget {
  final uploads = FirebaseFirestore.instance.collection("uploads");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "Welcome 👋",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            /// TOTAL VIDEOS
            StreamBuilder(
              stream: uploads.snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return CircularProgressIndicator();
                }

                int total = snapshot.data!.docs.length;

                return Card(
                  child: ListTile(
                    title: Text("Total Videos Uploaded"),
                    subtitle: Text("$total"),
                  ),
                );
              },
            ),

            SizedBox(height: 10),

            /// TODAY VIDEOS
            StreamBuilder(
              stream: uploads.snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return CircularProgressIndicator();
                }

                var docs = snapshot.data!.docs;

                int todayCount = docs.where((doc) {
                  Timestamp ts = doc["createdAt"];
                  DateTime date = ts.toDate();

                  DateTime now = DateTime.now();

                  return date.year == now.year &&
                      date.month == now.month &&
                      date.day == now.day;
                }).length;

                return Card(
                  child: ListTile(
                    title: Text("Videos Today"),
                    subtitle: Text("$todayCount"),
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            Text(
              "Quick Actions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    child: Text("Attendance"),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => AttendanceScreen()),
                      );
                    },
                  ),
                ),

                SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton(
                    child: Text("Break"),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => BreakScreen()),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
