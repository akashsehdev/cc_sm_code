import 'package:image_picker/image_picker.dart';
import 'dart:io';

Future<File?> pickVideo() async {
  final picker = ImagePicker();

  final XFile? video = await picker.pickVideo(source: ImageSource.camera);

  if (video == null) return null;

  return File(video.path);
}
