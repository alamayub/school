import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:file_picker/file_picker.dart';

import '../database/app_database.dart';

class UtilRepository {
  final AppDatabase db;

  const UtilRepository(this.db);

  Future<File?> pickImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg'],
    );

    if (result != null && result.files.single.path != null) {
      return File(result.files.single.path!);
    }

    return null; // User cancelled
  }

  Future<String> saveLogoLocally(File imageFile, {String? fileName}) async {
    final baseDir = await getApplicationSupportDirectory();

    // Create images folder inside app directory
    final imagesDir = Directory(path.join(baseDir.path, 'images'));

    if (!await imagesDir.exists()) {
      await imagesDir.create(recursive: true);
    }

    // Get original extension (.png, .jpg, etc.)
    final originalExtension = path.extension(imageFile.path);

    String finalName;

    if (fileName != null && fileName.isNotEmpty) {
      // Add extension if missing
      if (path.extension(fileName).isEmpty) {
        finalName = '$fileName$originalExtension';
      } else {
        finalName = fileName;
      }
    } else {
      finalName = path.basename(imageFile.path);
    }

    final savedImage = await imageFile.copy(
      path.join(imagesDir.path, finalName),
    );

    return savedImage.path;
  }
}
