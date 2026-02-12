import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

class ImageCompressor {
  static const int maxFileSize = 2 * 1024 * 1024; // 2MB in bytes

  static Future<File?> compressImageFile(File file) async {
    try {
      final int originalSize = await file.length();
      print('Original file size: ${originalSize / 1024} KB');

      if (originalSize <= maxFileSize) {
        print('Image is already under 2MB, no compression needed');
        return file;
      }

      final Directory tempDir = await getTemporaryDirectory();

      for (int quality in [70, 50, 30, 20, 10]) {
        final File? compressedFile = await _compressWithQuality(
          file,
          tempDir,
          quality: quality,
        );

        if (compressedFile != null) {
          final int compressedSize = await compressedFile.length();
          print('Quality $quality: ${compressedSize / 1024} KB');

          if (compressedSize <= maxFileSize) {
            print('✅ Compression successful with quality $quality');
            return compressedFile;
          }
        }
      }

      print('❌ All compression attempts failed');
      return null;
    } catch (e) {
      print('Image compression error: $e');
      return null;
    }
  }

  static Future<File?> _compressWithQuality(
    File file,
    Directory tempDir, {
    required int quality,
  }) async {
    try {
      final String targetPath =
          '${tempDir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}_q$quality.jpg';
      // Decode original size
      final decoded = await decodeImageFromList(file.readAsBytesSync());

      int targetWidth = decoded.width;
      int targetHeight = decoded.height;

      // Only shrink if image is large
      if (decoded.width > 1600) {
        targetWidth = 1600;
        targetHeight = (decoded.height * 1600) ~/ decoded.width;
      }
      // Get the result (could be File or XFile)
      final dynamic result = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: quality,
        minHeight: targetWidth,
        minWidth: targetHeight,
      );

      // Convert to File regardless of return type
      if (result == null) return null;

      final String filePath = result.path is String
          ? result.path
          : result.toString();
      return File(filePath);
    } catch (e) {
      print('Compression with quality $quality failed: $e');
      return null;
    }
  }
}
