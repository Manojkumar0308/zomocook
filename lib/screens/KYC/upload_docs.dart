import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:open_filex/open_filex.dart';
import 'package:zomocook_user/bloc/complete_profile/complete_profile_cubit.dart';
import 'package:zomocook_user/bloc/complete_profile/complete_profile_states.dart';
import 'package:zomocook_user/bloc/login/login_cubit.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/click_listner.dart';
import 'package:zomocook_user/components/comman_container.dart';
import 'package:zomocook_user/components/my_app_bar.dart';
import 'package:zomocook_user/components/my_button.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/space.dart';
import 'package:zomocook_user/widgets/customText.dart';

import '../../bloc/complete_profile/complete_profile_service.dart';
import '../../bloc/pdf_file_cubit/pdf_file_cubit.dart';
import '../../bloc/profile_pic/profile_pic_cubit.dart';
import '../../utils/helper.dart';
import '../../utils/image_compressor.dart';
import '../../widgets/upload_doc_container.dart';

class UploadDocs extends StatefulWidget {
  const UploadDocs({super.key, required this.userData});
  final Map<String, dynamic> userData;

  @override
  State<UploadDocs> createState() => _UploadDocsState();
}

class _UploadDocsState extends State<UploadDocs> {
  String? _validateDocuments(BuildContext context) {
    final idProof = context.read<IdFileCubit>().state;
    final academic = context.read<AcademicFileCubit>().state;
    final experience = context.read<ExperienceFileCubit>().state;
    final resume = context.read<ResumeFileCubit>().state;

    if (idProof == null) {
      return 'Please upload Identity Proof';
    }

    if (academic == null) {
      return 'Please upload Academic Certificate';
    }

    if (experience == null) {
      return 'Please upload Experience Certificate';
    }

    if (resume == null) {
      return 'Please upload Resume';
    }

    return null; // ✅ all documents uploaded
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    debugPrint('job Type id is ${widget.userData['job_type_id']}');
    debugPrint('job category id is ${widget.userData['job_category_id']}');
    debugPrint('state id is ${widget.userData['state_id']}');
    debugPrint('city id is ${widget.userData['city_id']}');
    debugPrint('date of birth is ${widget.userData['dob']}');

    // final idFileCubit = PdfFileCubit();
    // final academicFileCubit = PdfFileCubit();
    // final experienceFileCubit = PdfFileCubit();
    // final resumeFileCubit = PdfFileCubit();

    return Scaffold(
      backgroundColor: AppColor.appBlueClr,
      appBar: MyAppBar(txt: 'KYC Documents'),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: hrScreenPad(context)),
        margin: EdgeInsets.only(top: height * 0.01),
        decoration: BoxDecoration(
          color: AppColor.bgColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(getResponsiveFontSize(context, 0.017)),
            topRight: Radius.circular(getResponsiveFontSize(context, 0.017)),
          ),
        ),
        child: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 5.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GapV(0.02),
                  _docs(
                    height: height,
                    width: width,
                    context: context,
                    txt: 'Identity Proof',
                    isUploaded: false,
                    from: 'id',
                    cubit: context.read<IdFileCubit>(),
                    icon: AppImages.id,
                  ),
                  GapV(0.02),
                  _docs(
                    height: height,
                    width: width,
                    context: context,
                    txt: 'Academic Certificate',
                    isUploaded: false,
                    from: 'academic',
                    cubit: context.read<AcademicFileCubit>(),
                    icon: AppImages.certificate,
                  ),
                  GapV(0.02),
                  _docs(
                    height: height,
                    width: width,
                    context: context,
                    txt: 'Experience Certificate',
                    isUploaded: false,
                    from: 'ex',
                    cubit: context.read<ExperienceFileCubit>(),
                    icon: AppImages.experience,
                  ),
                  GapV(0.02),

                  _docs(
                    height: height,
                    width: width,
                    context: context,
                    txt: 'Resume',
                    isUploaded: false,
                    from: 'res',
                    cubit: context.read<ResumeFileCubit>(),
                    icon: AppImages.experience,
                  ),
                  GapV(0.03),
                  SixteenText(
                    txt: 'Notes: ',
                    weight: FontWeight.w700,
                    clr: AppColor.appRedClr.withValues(alpha: 0.8),
                  ),
                  GapV(0.01),
                  _notes(
                    'Accepted Identity Proofs: Aadhaar Card, PAN Card, Driving License, Passport',
                  ),
                  GapV(0.01),
                  _notes(
                    'Make sure the document or image is clear and readable.',
                  ),
                  GapV(0.01),
                  _notes(
                    'Ensure that all important information is fully visible and not cropped.',
                  ),

                  GapV(0.01),
                  _notes('Upload only genuine and valid documents.'),

                  GapV(0.05),
                  BlocConsumer<CompleteProfileCubit, CompleteProfileStates>(
                    builder: (context, state) {
                      final isLoading = state is CompleteProfileLoadingState;

                      return Column(
                        children: [
                          if (isLoading) ...[
                            const Center(
                              child: SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                          ],
                          MyButton(
                            name: isLoading ? 'Please wait...' : 'Submit',
                            click: () async {
                              final docError = _validateDocuments(context);
                              if (docError != null) {
                                Fluttertoast.showToast(msg: docError);
                                return;
                              }
                              final File? pickedImage = context
                                  .read<ProfilePicCubit>()
                                  .state
                                  .imageFile;

                              File? profileImage;

                              if (pickedImage != null) {
                                final compressed =
                                    await ImageCompressor.compressImageFile(
                                      pickedImage,
                                    );
                                profileImage = compressed ?? pickedImage;
                              }

                              final File idProof = context
                                  .read<IdFileCubit>()
                                  .state!;
                              final File academicCertificate = context
                                  .read<AcademicFileCubit>()
                                  .state!;
                              final File experienceCertificate = context
                                  .read<ExperienceFileCubit>()
                                  .state!;
                              final File resume = context
                                  .read<ResumeFileCubit>()
                                  .state!;

                              final token = context
                                  .read<LoginCubit>()
                                  .bearerToken;
                              final dob = Helper.formatDobForApi(
                                widget.userData['dob'],
                              );
                              debugPrint('formatted dob is $dob');

                              context
                                  .read<CompleteProfileCubit>()
                                  .completeProfile(
                                    context: context,
                                    name: widget.userData['name'],
                                    phoneNo: widget.userData['mobile'],
                                    email: widget.userData['email_id'],
                                    dob: Helper.formatDobForApi(
                                      widget.userData['dob'],
                                    ),
                                    gender: widget.userData['gender'],
                                    jobTypeId: widget.userData['job_type_id'],
                                    jobCategoryId:
                                        widget.userData['job_category_id'],
                                    stateId: widget.userData['state_id'],
                                    cityId: widget.userData['city_id'],
                                    address: widget.userData['address'],
                                    token: token,

                                    profileImage: profileImage,
                                    idProof: idProof,
                                    academicCertificate: academicCertificate,
                                    experienceCertificate:
                                        experienceCertificate,
                                    resume: resume,
                                  );
                            },
                          ),
                        ],
                      );
                    },
                    listener:
                        (BuildContext context, CompleteProfileStates state) {
                          if (state is CompleteProfileSuccessState) {
                            final resp = state.completeProfileResp;

                            Fluttertoast.showToast(msg: resp['message']);

                            if (resp['status'] == true) {
                              context.push(RouteName.underReviewDocs);
                            }
                          }

                          if (state is CompleteProfileErrorState) {
                            Fluttertoast.showToast(msg: state.err);
                          }
                        },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _notes(String txt) {
    return FourteenText(txt: '• $txt', clr: AppColor.greyColor);
  }

  Widget _docs({
    required double height,
    required double width,
    required BuildContext context,
    required String txt,
    required bool isUploaded,
    required PdfFileCubit cubit,
    required String from,
    required String icon,
  }) {
    return CommanContainer(
      boy: Row(
        children: [
          BlocBuilder<PdfFileCubit, File?>(
            bloc: cubit,
            builder: (context, file) {
              return InkWell(
                onTap: () {
                  if (file != null) {
                    OpenFilex.open(file.path);
                  }
                },
                child: Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    color: file != null ? AppColor.white : AppColor.appBlueClr,
                    borderRadius: BorderRadius.circular(
                      getResponsiveFontSize(context, 0.01),
                    ),
                    border: file == null
                        ? null
                        : Border.all(color: Colors.grey.shade200),
                  ),
                  child: Center(
                    child: file == null
                        ? Image.asset(icon, height: height * 0.04)
                        : Padding(
                            padding: const EdgeInsets.only(
                              left: 4,
                              right: 4,
                              top: 4,
                              bottom: 2,
                            ),
                            child: Column(
                              children: [
                                Image.asset(
                                  'assets/images/pdf_image.png',
                                  height: height * 0.04,
                                ),
                                SizedBox(height: 2),
                                CustomText(
                                  text: Helper.getFileName(file),
                                  fontSize: 8,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                  ),
                ),
              );
            },
          ),
          GapH(0.02),
          Expanded(
            child: BlocBuilder<PdfFileCubit, File?>(
              bloc: cubit,
              builder: (context, file) {
                final isUploaded = file != null;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SixteenText(txt: txt, weight: FontWeight.w700),
                    if (isUploaded) ...[
                      GapV(0.01),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(
                              getResponsiveFontSize(context, 0.0005),
                            ),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: 1.5,
                                color: AppColor.green,
                              ),
                            ),
                            child: Icon(
                              Icons.check_sharp,
                              color: AppColor.green,
                              size: getResponsiveFontSize(context, 0.01),
                            ),
                          ),
                          GapH(0.02),
                          FourteenText(
                            txt: 'Uploaded',
                            clr: AppColor.green,
                            weight: FontWeight.w700,
                          ),
                        ],
                      ),
                    ] else ...[
                      GapV(0.01),
                      FourteenText(
                        txt: from == 'academic'
                            ? 'Upload Academic Certificate'
                            : from == 'id'
                            ? 'Upload Identity Proof'
                            : from == 'res'
                            ? 'Upload Latest Resume'
                            : 'Upload Experience Certificate',
                        clr: AppColor.greyColor,
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
          GapH(0.02),

          BlocBuilder<PdfFileCubit, File?>(
            bloc: cubit,
            builder: (context, file) {
              return clickListner(
                borderRadius: getResponsiveFontSize(context, 0.004),
                onTap: () {
                  if (file != null) {
                    OpenFilex.open(file.path);
                  }
                },
                child: file != null
                    ? Container(
                        padding: EdgeInsets.all(
                          getResponsiveFontSize(context, 0.003),
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            getResponsiveFontSize(context, 0.005),
                          ),
                          border: Border.all(
                            width: 1,
                            color: AppColor.greyColor,
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: Icon(
                          Icons.remove_red_eye_outlined,
                          size: getResponsiveFontSize(context, 0.018),
                        ),
                      )
                    : SizedBox.shrink(),
              );
            },
          ),
          GapH(0.015),

          BlocBuilder<PdfFileCubit, File?>(
            bloc: cubit,
            builder: (context, file) {
              return clickListner(
                borderRadius: getResponsiveFontSize(context, 0.005),
                onTap: () async {
                  final File? file = await showDialog<File>(
                    context: context,
                    barrierDismissible: true,
                    builder: (_) => const UploadDocDialog(),
                  );

                  if (file != null) {
                    cubit.setFile(file);
                  }
                },
                child: Container(
                  padding: EdgeInsets.all(
                    getResponsiveFontSize(context, 0.003),
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      getResponsiveFontSize(context, 0.005),
                    ),
                    border: Border.all(
                      width: 1,
                      color: AppColor.greyColor,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Icon(
                    file == null
                        ? Icons.cloud_upload_outlined
                        : Icons.edit_outlined,

                    size: getResponsiveFontSize(context, 0.018),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
