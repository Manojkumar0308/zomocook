import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/social_media/social_media_state.dart';
import 'package:zomocook_user/bloc/social_media/load_social_model.dart';

import 'social_media_model.dart';
import 'social_media_service.dart';

class SocialMediaCubit extends Cubit<SocialMediaState> {
  SocialMediaCubit() : super(SocialMediaState([SocialMediaModel()]));

  void addSection() {
    final updatedList = List<SocialMediaModel>.from(state.list)
      ..add(SocialMediaModel());
    emit(SocialMediaState(updatedList));
  }

  // Prefill data from API response
  void prefillData(List<SocialMedia> socialMediaItems) {
    // Dispose existing controllers
    for (var item in state.list) {
      item.dispose();
    }

    // Create new models with prefilled data
    List<SocialMediaModel> newList = socialMediaItems.map((item) {
      final model = SocialMediaModel();
      model.ddController.text = item.platform ?? '';
      model.url.text = item.url ?? '';
      return model;
    }).toList();

    // If no data, keep one empty section
    if (newList.isEmpty) {
      newList.add(SocialMediaModel());
    }

    emit(SocialMediaState(newList));
  }

  List<int> getSelectedPlatformIds() {
    return state.list
        .map((item) => item.ddController.text)
        .where((text) => text.isNotEmpty)
        .map((name) {
      // Convert name to ID based on your items list
      switch (name) {
        case "Facebook":
          return 1;
        case "Instagram":
          return 2;
        case "Twitter":
          return 3;
        case "Linkedin":
          return 4;
        case "Youtube":
          return 5;
        default:
          return -1;
      }
    })
        .where((id) => id != -1)
        .toList();
  }

  // Get disabled IDs for a specific index
  List<int> getDisabledIdsForIndex(int currentIndex) {
    List<int> disabledIds = [];

    for (int i = 0; i < state.list.length; i++) {
      if (i != currentIndex) {
        final selectedText = state.list[i].ddController.text;
        if (selectedText.isNotEmpty) {
          // Convert name to ID
          int id = -1;
          switch (selectedText) {
            case "Facebook":
              id = 1;
              break;
            case "Instagram":
              id = 2;
              break;
            case "Twitter":
              id = 3;
              break;
            case "Linkedin":
              id = 4;
              break;
            case "Youtube":
              id = 5;
              break;
          }
          if (id != -1) {
            disabledIds.add(id);
          }
        }
      }
    }

    return disabledIds;
  }

  void removeSection(int index) {
    if (state.list.length == 1) return;

    state.list[index].dispose();

    final updatedList = List<SocialMediaModel>.from(state.list)
      ..removeAt(index);

    emit(SocialMediaState(updatedList));
  }

  @override
  Future<void> close() {
    for (final e in state.list) {
      e.dispose();
    }
    return super.close();
  }
}

class SocialMediaUploadCubit extends Cubit<SocialMediaStates> {
  SocialMediaUploadCubit() : super(SocialMediaInitial());

  Future<void> saveSocialCubit({
    required BuildContext context,
    required String tab,
    required List<String> social_type,
    required List<String> social_url,
  }) async {
    try {
      emit(SocialMediaLoading());
      final response = await SocialMediaService.saveSocial(
        context: context,
        tab: tab,
        social_type: social_type,
        social_url: social_url,
      );
      if (response != null && response.status == true) {
        emit(SocialMediaSuccess(response));
      } else {
        emit(SocialMediaError(response?.message ?? 'Something went wrong'));
      }
    } catch (e) {
      emit(SocialMediaError(e.toString()));
    }
  }

  Future<void> getSocialUrl({
    required BuildContext context,
    required String tab,
  }) async {
    try {
      emit(LoadSocialLoading());
      final response = await SocialMediaService.loadSocialData(
        context: context,
        tab: tab,
      );
      if (response != null && response.status == true) {
        emit(LoadSocialSuccess(response));
      } else {
        emit(LoadSocialError('Something went wrong'));
      }
    } catch (e) {
      emit(LoadSocialError(e.toString()));
    }
  }
}