import 'dart:io';
import 'package:bloc/bloc.dart';

class ProfilePicState {
  final File? imageFile;

  ProfilePicState({this.imageFile});

  ProfilePicState copyWith({
    File? imageFile,
    bool resetImageFile = false,
  }) {
    return ProfilePicState(
      imageFile: resetImageFile ? null : imageFile ?? this.imageFile,
    );
  }
}

class ProfilePicCubit extends Cubit<ProfilePicState> {
  ProfilePicCubit() : super(ProfilePicState());

  void setImage(File file) {
    emit(state.copyWith(imageFile: file));
  }

  void setCameraImage(File file) {
    emit(state.copyWith(imageFile: file));
  }

  void removeImage() {
    emit(state.copyWith(resetImageFile: true));
  }

  void reset() {
    emit(ProfilePicState());
  }
}