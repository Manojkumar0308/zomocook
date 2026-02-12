import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';
import 'model/cms_model.dart';
import 'privacy-policy-states.dart';

class PrivacyPolicyCubit extends Cubit<PrivacyPolicyState> {
  PrivacyPolicyCubit(): super(PrivacyPolicyInitialState());

Future<void> privacyPolicy(BuildContext context,String pageName) async {

  try{
    emit(PrivacyPolicyLoadingState());
    ApiServiceDio api = ApiServiceDio();
    final url = ApiEndpoints.baseUrl + ApiEndpoints.cmsList;
    final token = context.read<LoginCubit>().bearerToken;
    final headers = {"Authorization": "Bearer $token"};
    final body = {
      "pagename": pageName,
    };
  final  response  = await api.post(url, context, headers: headers,body: body);
    if(response!=null && response['status']==true){
      final cms = CmsModel.fromJson(response['data']);
      emit(PrivacyPolicySuccessState(cms));

    }else{
      emit(PrivacyPolicyErrorState(response['message'] ));
    }
  } on DioException catch (e) {
    String errorMessage = 'Something went wrong';

    if (e.response != null && e.response?.data != null) {
      final data = e.response!.data;

      /// API se proper message
      if (data is Map && data['message'] != null) {
        errorMessage = data['message'].toString();
      }
    } else if (e.message != null) {
      errorMessage = e.message!;
    }

    emit(PrivacyPolicyErrorState(errorMessage));
  }

  catch (e) {
    emit(PrivacyPolicyErrorState('Something went wrong'));
  }
}
  }
