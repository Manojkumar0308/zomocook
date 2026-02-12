import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';

class PdfFileCubit extends Cubit<File?> {
  PdfFileCubit() : super(null);

  void setFile(File file) => emit(file);
  void clear() => emit(null);
}

/// 👇 semantic cubits (same logic, different meaning)
class IdFileCubit extends PdfFileCubit {}

class AcademicFileCubit extends PdfFileCubit {}

class ExperienceFileCubit extends PdfFileCubit {}

class ResumeFileCubit extends PdfFileCubit {}
