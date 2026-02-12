import 'dart:io';

abstract class FileUploadState {}

class FileUploadInitial extends FileUploadState {}

class FileUploadLoading extends FileUploadState {}

class FileUploadSuccess extends FileUploadState {
  final File? file;
  final String fileName;

  FileUploadSuccess({this.file, required this.fileName});
}

class FileUploadError extends FileUploadState {
  final String message;

  FileUploadError(this.message);
}
