import 'package:cloud_firestore/cloud_firestore.dart';

Future uploadData(
  String userId,
  String category,
  String stall,
  String insta,
  String driveLink,
) async {
  await FirebaseFirestore.instance.collection("uploads").add({
    "userId": userId,
    "category": category,
    "stall": stall,
    "instaHandle": insta,
    "videoUrl": driveLink,
    "timestamp": Timestamp.now(),
  });
}
