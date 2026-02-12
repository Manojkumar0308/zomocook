import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/bloc/city_list/model/city_model.dart';
import 'package:zomocook_user/bloc/job_category/job_cat_cubit.dart';
import 'package:zomocook_user/bloc/job_category/job_cat_state.dart';
import 'package:zomocook_user/bloc/job_type/job_type_cubit.dart';
import 'package:zomocook_user/bloc/job_type/job_type_states.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/click_listner.dart';
import 'package:zomocook_user/components/my_app_bar.dart';
import 'package:zomocook_user/components/my_button.dart';
import 'package:zomocook_user/components/my_dropdown.dart';
import 'package:zomocook_user/components/radio_button.dart';
import 'package:zomocook_user/components/underline_field.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/cache_images.dart';

import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/space.dart';

import '../../bloc/candidate/candidate_cubit.dart';
import '../../bloc/complete_profile/complete_profile_cubit.dart';
import '../../bloc/complete_profile/complete_profile_states.dart';
import '../../bloc/login/autologin_cubit.dart';
import '../../bloc/login/login_cubit.dart';
import '../../bloc/profile_pic/profile_pic_cubit.dart';
import '../../bloc/state_list/model/state_model.dart';
import '../../bloc/text_update_cubit/text_update_cubit.dart';
import '../../data/dashboardCubit/dashboard_cubit.dart';
import '../../utils/helper.dart';
import '../../utils/image_compressor.dart';

class BasicInfo extends StatefulWidget {
  const BasicInfo({super.key, required this.data});
  final Map<String, dynamic> data;

  @override
  State<BasicInfo> createState() => _BasicInfoState();
}

class _BasicInfoState extends State<BasicInfo> {
  final nameController = TextEditingController();

  final mobileController = TextEditingController();

  final dobController = TextEditingController();
  final addController = TextEditingController();
  final exController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final jobTypeController = TextEditingController();
  final emailController = TextEditingController();
  final genderList = ["Male", "Female", "Other"];

  // String selectedGender = '';
  String selectCategory = '';

  @override
  void initState() {
    context.read<JobCatCubit>().jobCatApi(context);
    context.read<JobTypeCubit>().jobTypeApi(context);
    final phoneNo =
        widget.data['mobile'] ?? context.read<AutologinCubit>().mobile;

    if (phoneNo != null) {
      mobileController.text = phoneNo.toString();
    }
    final bool isFromProfile = widget.data['isFromProfile'] == true;
    if (isFromProfile) {
      _fillDataFromCandidate();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final bool isFromLogin = widget.data['isFromLogin'] == true;
    final bool isFromProfile = widget.data['isFromProfile'] == true;

    return Scaffold(
      appBar: MyAppBar(
        txt: 'Basic Information',
        isLogin: isFromLogin,
        isFromProfile: isFromProfile == true ? true : false,
        centerTitle: !isFromLogin,
      ),
      body: Stack(
        children: [
          Positioned.fill(child: Container(color: AppColor.appBlueClr)),
          Positioned(
            top: height * 0.075,
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: hrScreenPad(context)),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    getResponsiveFontSize(context, 0.017),
                  ),
                  topRight: Radius.circular(
                    getResponsiveFontSize(context, 0.017),
                  ),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GapV(0.08),

                    SixteenText(txt: 'Full Name'),
                    GapV(0.01),
                    UnderlineField(
                      controller: nameController,
                      hint: 'Enter Full Name',
                    ),
                    GapV(0.02),

                    SixteenText(txt: 'Mobile Number'),
                    GapV(0.01),
                    UnderlineField(
                      controller: mobileController,
                      readOnly: true,
                      hint: 'Enter Mobile Number',
                      keyboardType: TextInputType.number,
                      prefixIcon: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [SixteenText(txt: '+91')],
                      ),
                      maxLength: 10,
                    ),
                    GapV(0.02),
                    SixteenText(txt: 'Job Category'),
                    GapV(0.01),
                    BlocBuilder<JobCatCubit, JobCatState>(
                      builder: (context, state) {
                        if (state is JobCatSuccessState) {
                          final List data = state.jobCatResponse.data ?? [];

                          String? selectedValue;
                          final selectedId = context
                              .read<SelectedJobCategoryCubit>()
                              .state
                              ?.id;
                          if (selectedId != null) {
                            final selected = data.firstWhere(
                              (e) => e['id'] == selectedId,
                              orElse: () => null,
                            );
                            selectedValue = selected != null
                                ? selected['name'].toString()
                                : null;
                          }
                          return MyDropdown(
                            hintText: 'Select Job Category',
                            value: selectedValue,
                            list: data
                                .map<String>((e) => e['name'].toString())
                                .toList(),
                            onChanged: (value) {
                              final selected = data.firstWhere(
                                (e) => e['name'] == value,
                              );
                              context.read<SelectedJobCategoryCubit>().update(
                                selected['id'] as int,
                                selected['name'] as String,
                              );
                            },
                          );
                        }

                        return const SizedBox();
                      },
                    ),
                    GapV(0.02),
                    SixteenText(txt: 'Job Type'),
                    GapV(0.01),
                    BlocBuilder<JobTypeCubit, JobTypeState>(
                      builder: (context, state) {
                        if (state is JobTypeSuccessState) {
                          final List data = state.jobTypeResponse.data ?? [];
                          String? selectedValue;
                          final selectedId = context
                              .read<SelectedJobTypeCubit>()
                              .state
                              ?.id;
                          if (selectedId != null) {
                            final selected = data.firstWhere(
                              (e) => e['id'] == selectedId,
                              orElse: () => null,
                            );
                            selectedValue = selected != null
                                ? selected['job_type'].toString()
                                : null;
                          }

                          return MyDropdown(
                            hintText: 'Select Job Type',
                            value: selectedValue,
                            list: data
                                .map<String>((e) => e['job_type'].toString())
                                .toList(),
                            onChanged: (value) {
                              final selected = data.firstWhere(
                                (e) => e['job_type'] == value,
                              );
                              context.read<SelectedJobTypeCubit>().update(
                                selected['id'] as int,
                                selected['job_type'],
                              );
                            },
                          );
                        }

                        return const SizedBox();
                      },
                    ),
                    GapV(0.02),
                    SixteenText(txt: 'Email ID'),
                    GapV(0.01),
                    UnderlineField(
                      controller: emailController,
                      hint: 'Enter your email',
                      keyboardType: TextInputType.emailAddress,
                      maxLines: 1,
                    ),

                    GapV(0.02),

                    SixteenText(txt: 'D.O.B.'),
                    GapV(0.01),
                    InkWell(
                      onTap: () {
                        Helper().selectDob(context, dobController);
                      },
                      child: UnderlineField(
                        controller: dobController,
                        hint: 'Select D.O.B.',
                        readOnly: true,
                        enabled: false,
                        suffixIcon: Icon(
                          Icons.calendar_month_sharp,
                          size: getResponsiveFontSize(context, 0.02),
                        ),
                      ),
                    ),

                    GapV(0.02),

                    SixteenText(txt: 'Gender'),
                    GapV(0.03),

                    BlocBuilder<GenderCubit, SelectedItem?>(
                      builder: (context, selectedGenderState) {
                        return Wrap(
                          spacing: width * 0.06,
                          runSpacing: 0,
                          children: List.generate(genderList.length, (index) {
                            return clickListner(
                              borderRadius: 0.01,
                              onTap: () {
                                context.read<GenderCubit>().update(
                                  index,
                                  genderList[index],
                                );
                              },
                              child: RadioButton(
                                txt: genderList[index],
                                clickValue: selectedGenderState?.name ?? '',
                              ),
                            );
                          }),
                        );
                      },
                    ),

                    GapV(0.02),
                    SixteenText(txt: 'State'),
                    GapV(0.01),
                    InkWell(
                      onTap: () async {
                        final result = await context.push<StateModel>(
                          RouteName.stateScreen,
                        );

                        if (result != null) {
                          stateController.text = result.name;

                          context.read<SelectedStateCubit>().update(
                            result.id,
                            result.name,
                          );
                        }
                      },
                      child: UnderlineField(
                        controller: stateController,
                        hint: 'Select State',
                        readOnly: true,
                        enabled: false,
                        suffixIcon: Icon(
                          Icons.arrow_forward_ios,
                          size: getResponsiveFontSize(context, 0.015),
                        ),
                      ),
                    ),
                    GapV(0.02),
                    SixteenText(txt: 'City'),
                    GapV(0.01),
                    InkWell(
                      onTap: () async {
                        final stateId = context
                            .read<SelectedStateCubit>()
                            .state
                            ?.id;
                        if (stateId != null) {
                          final result = await context.push<CityModel>(
                            RouteName.cityScreen,
                          );

                          if (result != null) {
                            cityController.text = result.name;

                            context.read<SelectedCityCubit>().update(
                              result.id,
                              result.name,
                            );
                          }
                        } else {
                          Fluttertoast.showToast(msg: 'Please select state');
                        }
                      },
                      child: UnderlineField(
                        controller: cityController,
                        hint: 'Select City',
                        readOnly: true,
                        enabled: false,
                        suffixIcon: Icon(
                          Icons.arrow_forward_ios,
                          size: getResponsiveFontSize(context, 0.015),
                        ),
                      ),
                    ),
                    GapV(0.03),
                    SixteenText(txt: 'Address'),
                    GapV(0.01),
                    UnderlineField(
                      controller: addController,
                      hint: 'Enter Address',
                      minLines: 2,
                      maxLines: 4,
                    ),

                    GapV(0.02),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: height * 0.01,
            left: 0,
            right: 0,
            child: Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    height: 105,
                    width: 105,
                    decoration: BoxDecoration(
                      border: Border.all(width: 1.5, color: AppColor.white),
                      shape: BoxShape.circle,
                      color: Colors.grey.shade300,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 5,
                          color: AppColor.white.withValues(alpha: 0.2),
                          spreadRadius: 4,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    child: BlocBuilder<ProfilePicCubit, ProfilePicState>(
                      builder: (context, state) {
                        if (state.imageFile != null) {
                          return ClipOval(
                            child: Image.file(
                              state.imageFile!,

                              fit: BoxFit.cover,
                            ),
                          );
                        } else {
                          final candidate = context
                              .read<CandidateCubit>()
                              .state;
                          if (candidate != null) {
                            return CacheImages(
                              img: candidate.profileImage,
                              height: 105,
                              width: 105,
                              boxFit: BoxFit.cover,
                              boxShape: BoxShape.circle,
                              errorWidget: (_, __, ___) {
                                return Container(
                                  height: 105,
                                  width: 105,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.grey,
                                  ),
                                  child: const Icon(
                                    Icons.person,
                                    size: 55,
                                    color: Colors.white,
                                  ),
                                );
                              },
                            );
                          }
                        }

                        return Icon(
                          CupertinoIcons.person_alt_circle,
                          color: Colors.white,
                          size: 70,
                        );
                      },
                    ),
                  ),

                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: InkWell(
                      onTap: () {
                        Helper().showImagePickerDialog(context);
                      },
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          color: AppColor.appBlueClr,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 5.0),
          child: Container(
            color: AppColor.white,
            padding: EdgeInsets.symmetric(
              horizontal: hrScreenPad(context),
              vertical: 3,
            ),
            child: BlocConsumer<CompleteProfileCubit, CompleteProfileStates>(
              listener: (context, state) {
                if (state is CompleteProfileSuccessState) {
                  Fluttertoast.showToast(
                    msg:
                        state.completeProfileResp['message'] ??
                        'Profile updated',
                  );
                  context.push(RouteName.dashboard);
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    context.read<DashboardCubit>().updateTab(3);
                  });
                }

                if (state is CompleteProfileErrorState) {
                  Fluttertoast.showToast(msg: state.err);
                }
              },
              builder: (context, state) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (state is CompleteProfileLoadingState)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    MyButton(
                      name: state is CompleteProfileLoadingState
                          ? 'Loading...'
                          : 'Submit',
                      click: () async {
                        final error = _validateForm(context);
                        final candidate = context.read<CandidateCubit>().state;
                        if (error != null) {
                          Fluttertoast.showToast(msg: error);
                          return;
                        }
                        final gender = context.read<GenderCubit>().state?.name;
                        final category = context.read<CategoryCubit>().state;

                        print('gender and category is $gender and $category');
                        final userData = {
                          "name": nameController.text.trim(),
                          "mobile": mobileController.text.trim(),
                          "dob": dobController.text.trim(),
                          "gender": gender,
                          "address": addController.text.trim(),
                          "email_id": emailController.text.trim(),

                          "job_category_id": context
                              .read<SelectedJobCategoryCubit>()
                              .state
                              ?.id,
                          "job_type_id": context
                              .read<SelectedJobTypeCubit>()
                              .state
                              ?.id,
                          "state_id": context
                              .read<SelectedStateCubit>()
                              .state
                              ?.id,
                          "city_id": context
                              .read<SelectedCityCubit>()
                              .state
                              ?.id,
                        };
                        if (isFromProfile) {
                          final int jobCategoryId =
                              userData['job_category_id'] as int;
                          final int jobTypeId = userData['job_type_id'] as int;
                          final int stateId = userData['state_id'] as int;
                          final int cityId = userData['city_id'] as int;
                          final token = context.read<LoginCubit>().bearerToken;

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
                          } else {
                            profileImage = null;
                          }
                          String? dobToSend = Helper.formatDobForApi(
                            dobController.text.trim(),
                          );
                          dobToSend ??= Helper.formatDobForApi(candidate?.dob);

                          dobToSend ??= '';
                          print('dob is $dobToSend');
                          final result = await context
                              .read<CompleteProfileCubit>()
                              .completeProfile(
                                context: context,
                                name: userData['name'].toString(),
                                phoneNo: userData['mobile'].toString(),
                                email: userData['email_id'].toString(),
                                dob: dobToSend,
                                gender: userData['gender'].toString(),
                                jobTypeId: jobTypeId,
                                jobCategoryId: jobCategoryId,
                                stateId: stateId,
                                cityId: cityId,
                                address: userData['address'].toString(),
                                profileImage: profileImage,

                                token: token,
                              );
                        } else {
                          context.push(RouteName.uploadDocs, extra: userData);
                        }
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  String? _validateForm(BuildContext context) {
    final gender = context.read<GenderCubit>().state?.name;
    final pickedImage = context.read<ProfilePicCubit>().state.imageFile;
    // final category = context.read<CategoryCubit>().state;
    final jobCatId = context.read<SelectedJobCategoryCubit>().state?.id;
    final jobTypeId = context.read<SelectedJobTypeCubit>().state?.id;
    final stateId = context.read<SelectedStateCubit>().state?.id;
    final cityId = context.read<SelectedCityCubit>().state?.id;
    final candidate = context.read<CandidateCubit>().state;
    if (jobCatId == null) {
      return 'Please select job category';
    }
    if (jobTypeId == null) {
      return 'Please select job type';
    }

    if (nameController.text.trim().isEmpty) {
      return 'Please enter full name';
    }
    if (mobileController.text.trim().length != 10) {
      return 'Please enter valid mobile number';
    }

    if (emailController.text.trim().isEmpty) {
      return 'Please enter your email';
    }
    if (dobController.text.trim().isEmpty) {
      return 'Please select date of birth';
    }
    if (gender == null || gender.isEmpty) {
      return 'Please select gender';
    }
    if (stateId == null) {
      return 'Please select state';
    }

    if (cityId == null) {
      return 'Please select city';
    }
    if (addController.text.trim().isEmpty) {
      return 'Please enter address';
    }
    if (pickedImage == null &&
        (candidate?.profileImage == "" || candidate?.profileImage == null)) {
      return 'Please upload profile image';
    }

    return null;
  }

  void _fillDataFromCandidate() {
    final candidate = context.read<CandidateCubit>().state;

    if (candidate == null) return;

    nameController.text = candidate.name ?? '';
    mobileController.text = candidate.phoneNo ?? '';
    emailController.text = candidate.email ?? '';
    dobController.text = Helper.formatYyyyMmDdToDdMmYyyy(candidate.dob) ?? '';
    addController.text = candidate.address ?? '';

    stateController.text = candidate.stateName ?? '';
    cityController.text = candidate.cityName ?? '';

    /// selection cubits
    context.read<GenderCubit>().update(candidate.id, candidate.gender ?? '');

    // context.read<SelectedJobCategoryCubit>().update(
    //   // candidate.jobCategoryId,
    //   // candidate.jobCategory,
    // );

    // context.read<SelectedJobTypeCubit>().update(
    //   candidate.jobTypeId,
    //   candidate.jobType,
    // );

    context.read<SelectedStateCubit>().update(
      candidate.stateId,
      candidate.name,
    );
    context.read<SelectedCityCubit>().update(
      candidate.cityId,
      candidate.cityName,
    );
  }
}
