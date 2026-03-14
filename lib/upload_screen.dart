// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'services/upload_service.dart';

// class UploadScreen extends StatefulWidget {
//   @override
//   _UploadScreenState createState() => _UploadScreenState();
// }

// class VideoItem {
//   File file;
//   TextEditingController nameController;

//   VideoItem(this.file)
//     : nameController = TextEditingController(
//         text: "video_${DateTime.now().millisecondsSinceEpoch}",
//       );
// }

// class _UploadScreenState extends State<UploadScreen> {
//   List<VideoItem> videos = [];

//   TextEditingController folder = TextEditingController();
//   TextEditingController stall = TextEditingController();
//   TextEditingController insta = TextEditingController();

//   final picker = ImagePicker();

//   Future pickFromCamera() async {
//     final picked = await picker.pickVideo(source: ImageSource.camera);

//     if (picked != null) {
//       setState(() {
//         videos.add(VideoItem(File(picked.path)));
//       });
//     }
//   }

//   Future pickFromGallery() async {
//     final picked = await picker.pickVideo(source: ImageSource.gallery);

//     if (picked != null) {
//       setState(() {
//         videos.add(VideoItem(File(picked.path)));
//       });
//     }
//   }

//   uploadAll() async {
//     if (videos.isEmpty) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Please select video")));

//       return;
//     }

//     for (var video in videos) {
//       await UploadService.uploadVideo(
//         video.file,
//         folder.text,
//         video.nameController.text,
//         stall.text,
//         insta.text,
//       );
//     }

//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text("All Videos Uploaded")));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Upload Videos")),

//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.all(20),

//           child: Column(
//             children: [
//               TextField(
//                 controller: folder,
//                 decoration: InputDecoration(
//                   labelText: "Folder Name (example: Akash)",
//                 ),
//               ),

//               TextField(
//                 controller: stall,
//                 decoration: InputDecoration(labelText: "Stall Name"),
//               ),

//               TextField(
//                 controller: insta,
//                 decoration: InputDecoration(labelText: "Instagram Handle"),
//               ),

//               SizedBox(height: 20),

//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: pickFromCamera,
//                       child: Text("Record Video"),
//                     ),
//                   ),

//                   SizedBox(width: 10),

//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: pickFromGallery,
//                       child: Text("Gallery"),
//                     ),
//                   ),
//                 ],
//               ),

//               SizedBox(height: 20),

//               /// VIDEO LIST
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: videos.length,
//                 itemBuilder: (context, index) {
//                   return Card(
//                     child: Padding(
//                       padding: EdgeInsets.all(10),

//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,

//                         children: [
//                           Text(
//                             "Video ${index + 1}",
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),

//                           SizedBox(height: 8),

//                           TextField(
//                             controller: videos[index].nameController,
//                             decoration: InputDecoration(labelText: "File Name"),
//                           ),

//                           SizedBox(height: 10),

//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,

//                             children: [
//                               Text(
//                                 videos[index].file.path.split("/").last,
//                                 style: TextStyle(fontSize: 12),
//                               ),

//                               IconButton(
//                                 icon: Icon(Icons.delete),
//                                 onPressed: () {
//                                   setState(() {
//                                     videos.removeAt(index);
//                                   });
//                                 },
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),

//               SizedBox(height: 20),

//               ElevatedButton(
//                 onPressed: uploadAll,
//                 child: Text("Upload All Videos"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'services/upload_service.dart';

class UploadScreen extends StatefulWidget {
  @override
  _UploadScreenState createState() => _UploadScreenState();
}

class VideoItem {
  File file;
  TextEditingController nameController;

  VideoItem(this.file)
    : nameController = TextEditingController(
        text: "video_${DateTime.now().millisecondsSinceEpoch}",
      );
}

class _UploadScreenState extends State<UploadScreen> {
  List<VideoItem> videos = [];

  TextEditingController folder = TextEditingController();
  TextEditingController stall = TextEditingController();
  TextEditingController insta = TextEditingController();

  bool uploading = false;

  final picker = ImagePicker();

  Future pickFromCamera() async {
    final picked = await picker.pickVideo(source: ImageSource.camera);

    if (picked != null) {
      setState(() {
        videos.add(VideoItem(File(picked.path)));
      });
    }
  }

  Future pickFromGallery() async {
    final picked = await picker.pickVideo(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        videos.add(VideoItem(File(picked.path)));
      });
    }
  }

  // uploadAll() async {
  //   if (videos.isEmpty) {
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text("Select at least one video")));
  //     return;
  //   }

  //   for (var video in videos) {
  //     await UploadService.uploadVideo(
  //       video.file,
  //       folder.text,
  //       video.nameController.text,
  //       stall.text,
  //       insta.text,
  //     );
  //   }

  //   ScaffoldMessenger.of(
  //     context,
  //   ).showSnackBar(SnackBar(content: Text("Videos uploaded successfully")));
  // }
  uploadAll() async {
    if (videos.isEmpty) {
      return;
    }

    setState(() {
      uploading = true;
    });

    for (var video in videos) {
      await UploadService.uploadVideo(
        video.file,
        folder.text,
        video.nameController.text,
        stall.text,
        insta.text,
      );
    }

    setState(() {
      uploading = false;
    });

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Success"),
        content: Text("Videos Uploaded Successfully"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Upload Videos"), centerTitle: true),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// DETAILS SECTION
            Text(
              "Upload Details",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 15),

            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),

              child: Padding(
                padding: EdgeInsets.all(15),

                child: Column(
                  children: [
                    TextField(
                      controller: folder,
                      decoration: InputDecoration(labelText: "Folder Name"),
                    ),

                    SizedBox(height: 10),

                    TextField(
                      controller: stall,
                      decoration: InputDecoration(labelText: "Stall Name"),
                    ),

                    SizedBox(height: 10),

                    TextField(
                      controller: insta,
                      decoration: InputDecoration(
                        labelText: "Instagram Handle",
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 25),

            /// VIDEO PICK BUTTONS
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.videocam),
                    label: Text("Record"),
                    onPressed: pickFromCamera,
                  ),
                ),

                SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.photo_library),
                    label: Text("Gallery"),
                    onPressed: pickFromGallery,
                  ),
                ),
              ],
            ),

            SizedBox(height: 25),

            /// VIDEO LIST
            Text(
              "Selected Videos",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: videos.length,

              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,

                  child: Padding(
                    padding: EdgeInsets.all(12),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Video ${index + 1}",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        SizedBox(height: 8),

                        TextField(
                          controller: videos[index].nameController,
                          decoration: InputDecoration(labelText: "File Name"),
                        ),

                        SizedBox(height: 10),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Expanded(
                              child: Text(
                                videos[index].file.path.split("/").last,
                                style: TextStyle(fontSize: 12),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),

                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  videos.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 25),

            /// UPLOAD BUTTON
            uploading
                ? Center(child: CircularProgressIndicator())
                : SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),

                      onPressed: uploadAll,

                      child: Text("Upload All Videos"),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
