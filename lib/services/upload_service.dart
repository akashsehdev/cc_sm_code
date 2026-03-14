// import 'dart:io';
// import 'package:http/http.dart' as http;
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class UploadService {
//   static Future uploadVideo(File video, String stall, String insta) async {
//     var request = http.MultipartRequest(
//       "POST",
//       Uri.parse("http://YOUR_SERVER_IP:3000/upload"),
//     );

//     request.files.add(await http.MultipartFile.fromPath("video", video.path));

//     request.fields["userId"] = FirebaseAuth.instance.currentUser!.uid;

//     request.fields["stall"] = stall;

//     var response = await request.send();

//     String driveLink = await response.stream.bytesToString();

//     await FirebaseFirestore.instance.collection("uploads").add({
//       "userId": FirebaseAuth.instance.currentUser!.uid,
//       "stall": stall,
//       "insta": insta,
//       "videoUrl": driveLink,
//       "time": Timestamp.now(),
//     });
//   }
// }
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';

class UploadService {
  static Future uploadVideo(
    File video,
    String folder,
    String fileName,
    String stall,
    String insta,
  ) async {
    var request = http.MultipartRequest(
      "POST",
      Uri.parse("http://192.168.1.36:3000/upload"),
    );

    request.files.add(await http.MultipartFile.fromPath("video", video.path));

    request.fields["folderName"] = folder;
    request.fields["fileName"] = fileName;
    request.fields["stall"] = stall;
    request.fields["insta"] = insta;

    var response = await request.send();

    String driveLink = await response.stream.bytesToString();

    await FirebaseFirestore.instance.collection("uploads").add({
      "folder": folder,
      "fileName": fileName,
      "stall": stall,
      "insta": insta,
      "videoUrl": driveLink,
      "createdAt": DateTime.now(),
    });

    print("Drive URL: $driveLink");
  }
}
