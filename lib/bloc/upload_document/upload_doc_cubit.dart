import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'upload_doc_service.dart';
import 'upload_doc_state.dart';

class UploadDocCubit extends Cubit<UploadDocState> {
  UploadDocCubit() : super(UploadDocInitialState());

  Future<void> uploadDocuments({
    required BuildContext context,
    required String idProofType,
    required String tab,
    dynamic idProof,
    dynamic addressProof,
    dynamic policeVerification,
    dynamic resume,
    dynamic academicCertificate,
    dynamic experienceCertificate,
  }) async {
    final DocumentUploadService service = DocumentUploadService();
    try {
      emit(UploadDocLoadingState());

      final response = await service.uploadDocuments(
        context: context,
        idProofType: idProofType,
        tab: tab,
        // Only send File objects, not null
        idProof: idProof is File ? idProof : null,
        addressProof: addressProof is File ? addressProof : null,
        policeVerification: policeVerification is File ? policeVerification : null,
        resume: resume is File ? resume : null,
        academicCertificate: academicCertificate is File ? academicCertificate : null,
        experienceCertificate: experienceCertificate is File ? experienceCertificate : null,
      );

      if (response != null && response.status == true) {
        emit(UploadDocSuccessState(response));
      } else {
        emit(UploadDocErrorState(response?.message ?? 'Something went wrong'));
      }
    } catch (e) {
      emit(UploadDocErrorState(e.toString()));
    }
  }
}