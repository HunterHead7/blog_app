import 'dart:io';

import 'package:image_picker/image_picker.dart';

Future<File?> pickImage() async {
  try {
    final fileX = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (fileX != null) {
      return File(fileX.path);
    }
    return null;
  } catch (e) {
    return null;
  }
}
