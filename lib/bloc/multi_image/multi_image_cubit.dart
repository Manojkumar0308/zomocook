import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'multi_image_state.dart';

class MultiImageCubit extends Cubit<MultiImageState> {
  MultiImageCubit() : super(MultiImageInitial());

  final ImagePicker _picker = ImagePicker();
  final List<File> _images = [];

  List<File> get images => _images;

  /// Pick multiple images
  Future<void> pickImages() async {

    try {
      emit(MultiImageLoading());


      final pickedFiles = await _picker.pickMultiImage();


// User cancelled
      if (pickedFiles.isEmpty) {
        emit(MultiImageUpdated(List.from(_images)));
        return;
      }
      for (var img in pickedFiles) {
        final file = File(img.path);
        final sizeInBytes = file.lengthSync();

        if (sizeInBytes > 2 * 1024 * 1024) {

          Fluttertoast.showToast(
            msg: 'File size must not be greater than 2 MB',
          );
          continue; // is image ko add mat karo
        }

        _images.add(file);
      }




      emit(MultiImageUpdated(List.from(_images)));
    } catch (e) {
      emit(MultiImageError("Failed to pick images"));
    }
  }

  /// Remove image
  void removeImage(int index) {
    _images.removeAt(index);
    emit(MultiImageUpdated(List.from(_images)));
  }

  void clearAll() {
    debugPrint('🧹 Clearing All Images - Current: ${_images.length}');
    _images.clear();
    debugPrint('🧹 After Clear: ${_images.length}');

    // ✅ Emit empty list state
    emit(MultiImageUpdated([]));
    debugPrint('✅ Empty State Emitted');
  }
}