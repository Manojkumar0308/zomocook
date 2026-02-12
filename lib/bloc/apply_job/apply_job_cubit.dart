import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:zomocook_user/bloc/apply_job/apply_job_states.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/utils/app_color.dart';

import 'apply_job_service.dart';

class ApplyJobCubit extends Cubit<ApplyJobStates> {
  ApplyJobCubit() : super(ApplyJobInitialState());

  Future<void> applyJob({
    required BuildContext context,
    required String jobId,
    required String jobTypeId,
    required String jobCatId,
    required String jobPosId,
    required String jobPosTableId,
  }) async {
    try {
      emit(ApplyJobLoadingState());
      final response = await ApplyJobService.applyJobApi(
        context: context,
        jobId: jobId,
        jobTypeId: jobTypeId,
        jobCatId: jobCatId,
        jobPosId: jobPosId,
        jobPosTableId: jobPosTableId,
      );
      if (response != null && response.status == true) {
        showSuccessPopup(
          context,
          response.message.toString(),
          response.status!,
        );
        emit(ApplyJobSuccessState(response));
      } else {
        showSuccessPopup(
          context,
          response!.message.toString(),
          response.status!,
        );
        emit(ApplyJobErrorState(response.message ?? "Failed to load data"));
      }
    } catch (e) {
      emit(ApplyJobErrorState(e.toString()));
    }
  }

  void showSuccessPopup(BuildContext context, String message, bool status) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                status == true
                    ? Lottie.asset(
                        'assets/lottie/success_file.json',
                        width: 140,
                        height: 140,
                        fit: BoxFit.contain,
                      )
                    : Lottie.asset(
                        'assets/lottie/alert.json',
                        width: 140,
                        height: 140,
                        fit: BoxFit.contain,
                      ),
                SizedBox(height: 10.0),
                FourteenText(
                  txt:message,
                  align: TextAlign.center,
                  weight: FontWeight.w600,
                ),
                SizedBox(height: 20.0),
                SizedBox(
                  width: 150,
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // context.pop();
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                        side: BorderSide(
                          color: AppColor.appBlueClr,width: 2
                        ), // optional border
                      ),
                      shadowColor: Colors.black.withOpacity(0.1),
                      elevation: 2,
                    ),
                    child: FourteenText(txt: 'Close',clr: AppColor.appBlueClr,weight: FontWeight.w600,),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
