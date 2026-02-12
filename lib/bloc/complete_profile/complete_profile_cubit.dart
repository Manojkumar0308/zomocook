import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/complete_profile/complete_profile_service.dart';
import 'package:zomocook_user/bloc/complete_profile/complete_profile_states.dart';

import '../../model/candidate_model.dart';
import '../candidate/candidate_cubit.dart';

class CompleteProfileCubit extends Cubit<CompleteProfileStates> {
  CompleteProfileCubit() : super(CompleteProfileInitialState());
  int? userId;
  Future<Map<String, dynamic>?> completeProfile({
    required BuildContext context,
    required String? name,
    required String? phoneNo,
    required String? email,
    required String? dob,
    required String? gender,
    required int? jobTypeId,
    required int? jobCategoryId,
    required int? stateId,
    required int? cityId,
    required String address,
    File? profileImage,
    File? idProof,
    File? academicCertificate,
    File? experienceCertificate,
    File? resume,
    required String token,
  }) async {
    try {
      emit(CompleteProfileLoadingState());
      debugPrint('📤 COMPLETE PROFILE REQUEST');
      debugPrint('name: $name');
      debugPrint('phone: $phoneNo');
      debugPrint('email: $email');
      debugPrint('dob: $dob');
      debugPrint('gender: $gender');
      debugPrint('jobTypeId: $jobTypeId');
      debugPrint('jobCategoryId: $jobCategoryId');
      debugPrint('stateId: $stateId');
      debugPrint('cityId: $cityId');
      debugPrint('address: $address');
      debugPrint('token: $token');

      final response = await ProfileService.completeProfile(
        context: context,
        name: name ?? '',
        phoneNo: phoneNo ?? '',
        email: email ?? '',
        dob: dob ?? '',
        gender: gender ?? '',
        jobTypeId: jobTypeId ?? 0,
        jobCategoryId: jobCategoryId ?? 0,
        stateId: stateId ?? 0,
        cityId: cityId ?? 0,
        address: address,
        profileImage: profileImage,
        idProof: idProof,
        academicCertificate: academicCertificate,
        experienceCertificate: experienceCertificate,
        resume: resume,
        token: token,
      );

      debugPrint('📥 COMPLETE PROFILE RESPONSE');
      debugPrint(response.toString());

      if (response == null) {
        emit(CompleteProfileErrorState(err: 'No response from server'));
        return null;
      }

      if (response['status'] == true) {
        final candidateData = response['data']?['candidate'];
        if (candidateData != null && candidateData is Map<String, dynamic>) {
          final candidateModel = CandidateModel.fromJson(candidateData);
          context.read<CandidateCubit>().emit(candidateModel);
          userId = candidateModel.id;

        emit(CompleteProfileSuccessState(completeProfileResp: response));}
      } else {
        emit(
          CompleteProfileErrorState(
            err: response['message'] ?? 'Profile update failed',
          ),
        );
      }
      return response;
    } catch (e) {
      String errorMessage = 'Something went wrong';

      if (e is DioException) {
        if (e.response != null &&
            e.response?.data != null &&
            e.response?.data['message'] != null) {
          errorMessage = e.response!.data['message'];
        } else if (e.message != null) {
          errorMessage = e.message!;
        }
      } else {
        errorMessage = e.toString();
      }

      emit(CompleteProfileErrorState(err: errorMessage));

      return {'status': false, 'message': errorMessage};
    }
  }

  void updateUserId(int id) {
    userId = id;
    debugPrint('User Id  updated: $userId');
  }
}
