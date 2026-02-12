import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:open_filex/open_filex.dart';
import 'package:url_launcher/url_launcher.dart';

import 'file_upload_states.dart';

class FileUploadCubit extends Cubit<FileUploadState> {
  FileUploadCubit() : super(FileUploadInitial());

  File? pickedFile;
  String? fileUrl;

  /// Pick File
  Future<void> pickFile() async {
    try {
      emit(FileUploadLoading());

      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx'],
      );

      if (result == null) {
        emit(FileUploadError("File selection cancelled"));
        return;
      }

      pickedFile = File(result.files.single.path!);
      fileUrl = null;

      emit(
        FileUploadSuccess(
          file: pickedFile!,
          fileName: result.files.single.name,
        ),
      );
    } catch (e) {
      emit(FileUploadError(e.toString()));
    }
  }


  /// Open File
  Future<void> openFile() async {
    if (pickedFile != null) {
      await OpenFilex.open(pickedFile!.path);
    } else if (fileUrl != null) {
      debugPrint('open file url is $fileUrl');
      final uri = Uri.parse(fileUrl!);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        emit(FileUploadError("Cannot open file URL"));
      }
    } else {
      emit(FileUploadError("No file to open"));
    }
  }

  void setFromUrl(String url) {
    fileUrl = url;
    pickedFile = null;

    emit(
      FileUploadSuccess(
        fileName: url.split('/').last,
        file: null, // 👈 filename extract
      ),
    );
  }

  /// Clear File
  void clearFile() {
    pickedFile = null;
    fileUrl = null;
    emit(FileUploadInitial());
  }
}
