import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/bloc/complete_profile/complete_profile_cubit.dart';
import 'package:zomocook_user/bloc/logout/logout_cubit.dart';
import 'package:zomocook_user/bloc/logout/logout_state.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/click_listner.dart';
import 'package:zomocook_user/data/helper/helper_cubit.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/cache_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/space.dart';
import 'package:zomocook_user/utils/svg_images.dart';
import 'package:zomocook_user/utils/utils.dart';

import '../../bloc/candidate/candidate_cubit.dart';
import '../../bloc/delete_account/del_account_cubit.dart';
import '../../bloc/delete_account/del_reason_states.dart';
import '../../data/dashboardCubit/dashboard_cubit.dart';
import '../../model/candidate_model.dart';
import '../../utils/helper.dart';
import '../../widgets/confirm_dialog.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return BlocListener<DelAccountCubit, DelReasonStates>(
      listener: (context, state) {
        if (state is DelReasonSuccess) {
          showModalBottomSheet(
            context: context,
            useRootNavigator: true,
            isScrollControlled: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (_) =>
                DeleteReasonSheet(reasons: state.delReasonModel.data ?? []),
          );
        }

        if (state is DelReasonError) {
          Fluttertoast.showToast(msg: state.err);
        }
      },

      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: hrScreenPad(context)),
              child: BlocBuilder<CandidateCubit, CandidateModel?>(
                builder: (context, candidate) {
                  debugPrint('Profile rebuild with name: ${candidate?.name}');
                  final String jobPositions =
                      (candidate?.jobPosition != null &&
                          candidate!.jobPosition.isNotEmpty)
                      ? candidate.jobPosition
                            .map((cat) => cat['position_name'])
                            .join(' | ')
                      : '-';
                  final String jobCategory =
                      (candidate?.jobCategory != null &&
                          candidate!.jobCategory.isNotEmpty)
                      ? candidate.jobCategory
                            .map((cat) => cat['name'])
                            .join(' | ')
                      : '-';
                  final String imageUrl =
                      (candidate?.profileImage.trim().isNotEmpty == true)
                      ? candidate!.profileImage
                      : '';
                  final String name =
                      (candidate?.name.trim().isNotEmpty == true)
                      ? candidate!.name
                      : '-';

                  final String phone =
                      (candidate?.phoneNo.trim().isNotEmpty == true)
                      ? candidate!.phoneNo
                      : '-';

                  final String email =
                      (candidate?.email.trim().isNotEmpty == true)
                      ? candidate!.email
                      : '-';
                  final String dob = (candidate?.dob.trim().isNotEmpty == true)
                      ? candidate!.dob
                      : '-';

                  final String address =
                      (candidate?.address.trim().isNotEmpty == true)
                      ? candidate!.address
                      : '-';
                  final String gender =
                      (candidate?.gender.trim().isNotEmpty == true)
                      ? candidate!.gender
                      : '-';

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GapV(0.02),
                      Align(
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColor.appRedClr,
                                  width: 2.5,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: CacheImages(
                                  boxFit: BoxFit.cover,
                                  boxShape: BoxShape.circle,
                                  img: imageUrl,
                                  height: 100,
                                  width: 100,
                                  errorWidget: (_, __, ___) {
                                    return Container(
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.grey,
                                      ),
                                      child: const Icon(
                                        Icons.person,
                                        size: 50,
                                        color: Colors.white,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),

                            GapV(0.02),
                            EighteenText(txt: name, weight: FontWeight.w700),
                            GapV(0.005),
                            TwelveText(
                              txt: '$jobPositions',
                              weight: FontWeight.w600,
                              align: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      GapV(0.03),
                      SixteenText(
                        txt: 'Basic Details',
                        weight: FontWeight.w600,
                      ),

                      Container(
                        margin: EdgeInsets.only(top: height * 0.015),
                        padding: EdgeInsets.all(
                          getResponsiveFontSize(context, 0.015),
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(
                            getResponsiveFontSize(context, 0.01),
                          ),
                        ),

                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  'assets/svg/job_pref.svg',
                                  height: 22,
                                ),
                                GapH(0.013),
                                Expanded(
                                  child: FourteenText(
                                    txt: 'Cooking Category',
                                    weight: FontWeight.w600,
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: FourteenText(txt: jobCategory),
                                  ),
                                ),
                              ],
                            ),
                            GapV(0.013),
                            infoRow(
                              title: 'Mobile No',
                              value: '+91$phone',
                              assetName: 'call.svg',
                            ),
                            GapV(0.013),
                            infoRow(
                              title: 'Email',
                              value: email,
                              assetName: 'email.svg',
                            ),
                            GapV(0.013),
                            infoRow(
                              title: 'Gender',
                              value: gender,
                              assetName: 'gender.svg',
                            ),
                            GapV(0.013),
                            infoRow(
                              title: 'D.O.B.',
                              value: Helper.formatYyyyMmDdToDdMmYyyy(
                                dob,
                              ).toString(),
                              assetName: 'age.svg',
                            ),
                            GapV(0.013),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  'assets/images/location_add.png',
                                  height: 20,
                                ),
                                GapH(0.013),
                                Expanded(
                                  child: FourteenText(
                                    txt: 'Address',
                                    weight: FontWeight.w600,
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: FourteenText(txt: address),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      GapV(0.03),
                      SixteenText(
                        txt: 'Account Details',
                        weight: FontWeight.w600,
                      ),
                      GapV(0.02),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColor.blackColor),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              rowTextIconName(
                                txt: 'Edit Profile',
                                img: SvgImages.editProf,
                                onTap: () {
                                  context.push(
                                    RouteName.completeInfo,
                                    extra: {
                                      "isFromLogin": true,
                                      "isFromProfile": true,

                                      "mobile": '+91$phone',
                                    },
                                  );
                                  // context.push(
                                  //   RouteName.completeProfile,
                                  //   extra: {'isFromProfile': true},
                                  // );
                                },
                              ),
                              GapV(0.02),

                              rowTextIconName(
                                txt: 'Notifications',
                                img: SvgImages.notifications,
                                onTap: () {
                                  context.push(RouteName.notificationPage,extra: {
                                    "isFromNotification": false,
                                  });

                                },
                              ),
                              GapV(0.02),
                              rowTextIconName(
                                txt: 'Delete My Account',

                                img: SvgImages.delAcc,
                                onTap: () {
                                  context.read<DelAccountCubit>().delReason(
                                    context: context,
                                  );

                                },
                              ),
                              GapV(0.02),
                              BlocConsumer<LogoutCubit, LogoutState>(
                                builder: (context, state) {
                                  return rowTextIconName(
                                    txt: 'Logout',
                                    img: SvgImages.logout,
                                    onTap: () {
                                      final id =
                                          context
                                              .read<CompleteProfileCubit>()
                                              .userId ??
                                          '';
                                      context.read<LogoutCubit>().logoutApi(
                                        context,
                                        id.toString(),
                                      );
                                    },
                                  );
                                },
                                listener:
                                    (BuildContext context, LogoutState state) {
                                      if (state is LogoutLoadingState) {
                                        CircularProgressIndicator();
                                      }
                                      if (state is LogoutSuccessState) {
                                        context.read<DashboardCubit>().reset();
                                        context.read<CandidateCubit>().clear();

                                        context.pushReplacement(
                                          RouteName.loginPage,
                                        );
                                      }
                                      if (state is LogoutErrorState) {
                                        Fluttertoast.showToast(
                                          msg: state.logoutRespError,
                                        );
                                      }
                                    },
                              ),
                            ],
                          ),
                        ),
                      ),

                      GapV(0.02),

                      SixteenText(txt: 'More', weight: FontWeight.w600),
                      GapV(0.02),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColor.blackColor),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              rowTextIconName(
                                txt: 'Help & Support',
                                img: SvgImages.support,
                                onTap: () {
                                  context.push(RouteName.supportPage);
                                },
                              ),
                              GapV(0.02),
                              rowTextIconName(
                                txt: 'Terms & Conditions',

                                img: SvgImages.term,
                                onTap: () {
                                context.push(RouteName.termCon);
                                },
                              ),
                              GapV(0.02),
                              rowTextIconName(
                                txt: 'Privacy & Policy',

                                img: SvgImages.pvc,
                                onTap: () {
                                  context.push(RouteName.privacyPolicy);

                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      GapV(0.02),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget infoRow({
  required String title,
  required String value,
  required String assetName,
}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      SvgPicture.asset('assets/svg/$assetName', height: 22),
      GapH(0.012),
      Expanded(
        child: FourteenText(txt: title, weight: FontWeight.w600),
      ),
      Expanded(
        child: Align(
          alignment: Alignment.centerLeft,
          child: FourteenText(txt: value),
        ),
      ),
    ],
  );
}

Widget rowTextIconName({
  required String txt,

  required String img,
  required void Function() onTap,
}) {
  return clickListner(
    borderRadius: 5,
    onTap: onTap,
    child: Row(
      children: [
        SvgPicture.asset(img, height: 22),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: FourteenText(txt: txt),
          ),
        ),
        SvgPicture.asset(SvgImages.forwordArrow, height: 16),
      ],
    ),
  );
}

Widget title(String txt) {
  return SixteenText(txt: txt, weight: FontWeight.w700);
}

class DeleteReasonSheet extends StatefulWidget {
  final List<dynamic> reasons;

  const DeleteReasonSheet({super.key, required this.reasons});

  @override
  State<DeleteReasonSheet> createState() => _DeleteReasonSheetState();
}

class _DeleteReasonSheetState extends State<DeleteReasonSheet> {
  String? selectedReason;
TextEditingController reasonController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GapV(0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SixteenText(
                  txt: "Why are you deleting your account?",
                  weight: FontWeight.w600,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.close, color: AppColor.appRedClr, size: 26),
                ),
              ],
            ),
            const SizedBox(height: 15),

            /// Reasons List
            ...widget.reasons.map((e) {
              final reason = e.reason.toString();

              return RadioListTile<String>(
                value: reason,
                groupValue: selectedReason,
                title: FourteenText(txt: reason),
                onChanged: (val) {
                  setState(() {
                    selectedReason = val;
                    debugPrint('selectedReason is $selectedReason');
                  });
                },
              );
            }).toList(),

            const SizedBox(height: 10),

            /// Delete Button
            SizedBox(
              height: 45,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.appRedClr,
                ),

                onPressed: () {
                  if (selectedReason == null) {
                    Fluttertoast.showToast(msg: 'Please select a reason');
                    return;
                  }
                        showAppDialog(
                          context,
                          AppConfirmDialog(
                            topWidget: Icon(CupertinoIcons.person_alt_circle,size: 50,color: AppColor.appBlueClr,),
                            message:
                                "Are you sure you want to delete your account?",
                            reasonWidget: Container(
                             child: TextField(
                                controller: reasonController,
                                cursorColor: AppColor.appRedClr,
                                keyboardType: TextInputType.multiline,
                                maxLines: null,
                                style: TextStyle(fontSize: 13),maxLength: 200,

                                decoration: InputDecoration(
                                  hintText: 'Enter Reason',
                                hintStyle: TextStyle(fontSize: 13,color: Colors.grey),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color:Colors.grey.shade300, // normal color
                                      width: 1,                // normal width
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: AppColor.appRedClr, // focus color
                                      width: 1.2,                 // focus width
                                    ),
                                  ),
                                ),


                            ),),
                            actionButton:
                                BlocConsumer<
                                  DeleteAccCubit,
                                  DeleteAccountStates
                                >(
                                  listener: (BuildContext context, state) {
                                    if (state is DelAccountSuccess) {
                                      Fluttertoast.showToast(
                                        msg:
                                            state.commonResponseModel.message ??
                                            "Account deleted successfully",
                                      );
                                      // dialog close
                                      Navigator.of(context, rootNavigator: true).pop();

                                      // bottomsheet close
                                      Navigator.of(context, rootNavigator: true).pop();

                                      context.go(RouteName.onBoard);
                                    }
                                    if (state is DelAccountError) {
                                      Fluttertoast.showToast(msg: state.err);
                                    }
                                  },
                                  builder: (context, state) {
                                    final bool isLoading =
                                        state is DelAccountLoading;
                                    return ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColor.appRedClr,
                                      ),
                                      onPressed: () {
                                        context
                                            .read<DeleteAccCubit>()
                                            .delAccount(
                                              context: context,
                                              reason: selectedReason ?? '',
                                          remark: reasonController.text.trim().isEmpty?'':reasonController.text.trim(),
                                            );

                                        print(
                                          "Selected reason: $selectedReason",
                                        );
                                        // Navigator.pop(context);
                                      },
                                      child: isLoading
                                          ? SizedBox(
                                              height: 15,
                                              width: 15,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: AppColor.white,
                                              ),
                                            )
                                          : FourteenText(
                                              txt: "Delete",
                                              weight: FontWeight.w600,
                                              clr: AppColor.white,
                                            ),
                                    );
                                  },
                                ),
                          ),
                        );


                        print("Selected reason: $selectedReason");
                      },
                child: FourteenText(
                  txt: "Delete Account",
                  weight: FontWeight.w600,
                  clr: AppColor.white,
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
