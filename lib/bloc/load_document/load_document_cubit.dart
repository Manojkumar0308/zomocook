import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/load_document/load_document_states.dart';

import 'load_document_service.dart';

class LoadDocumentCubit extends Cubit<LoadDocumentStates> {
  LoadDocumentCubit() : super(LoadDocumentInitial());
  Future<void> loadDocument({
    required BuildContext context,
    required String tab,
  }) async {
    try {
      emit(LoadDocumentLoading());
      final response = await LoadDocumentService.loadDocs(
        context: context,
        tab: tab,
      );
      if (response != null && response.status == true) {
        emit(LoadDocumentSuccess(loadDocumentModel: response));
      } else {
        emit(LoadDocumentError(err: 'Something went wrong'));
      }
    } catch (e) {
      emit(LoadDocumentError(err: e.toString()));
    }
  }
}
