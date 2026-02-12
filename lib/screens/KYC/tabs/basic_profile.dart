import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/bloc/tabs_bloc/cubit/basic_cubit.dart';
import 'package:zomocook_user/bloc/tabs_bloc/cubit/save_basic_cubit.dart';

import '../../../bloc/candidate/candidate_cubit.dart';
import '../../../bloc/city_list/model/city_model.dart';
import '../../../bloc/login/autologin_cubit.dart';
import '../../../bloc/profile_pic/profile_pic_cubit.dart';
import '../../../bloc/state_list/model/state_model.dart';
import '../../../bloc/tabs_bloc/states/tabs_states.dart';
import '../../../bloc/text_update_cubit/text_update_cubit.dart';
import '../../../components/all_txt.dart';
import '../../../components/border_line_fields.dart';
import '../../../components/click_listner.dart';
import '../../../components/radio_button.dart';
import '../../../routes/route_name.dart';
import '../../../utils/app_color.dart';
import '../../../utils/cache_images.dart';
import '../../../utils/dimension.dart';
import '../../../utils/helper.dart';
import '../../../utils/image_compressor.dart';
import '../../../utils/space.dart';

class BasicProfile extends StatefulWidget {
  const BasicProfile({super.key, required this.data});
  final Map<String, dynamic> data;

  @override
  State<BasicProfile> createState() => _BasicProfileState();
}

class _BasicProfileState extends State<BasicProfile> {
  TextEditingController controller = TextEditingController();

  final mobileController = TextEditingController();

  final altMobController = TextEditingController();

  final ageController = TextEditingController();

  final dobController = TextEditingController();

  final addController = TextEditingController();

  final experienceController = TextEditingController();

  final cityController = TextEditingController();

  final stateController = TextEditingController();

  final jobTypeController = TextEditingController();

  final emailController = TextEditingController();

  final genderList = ["Male", "Female", "Other"];

  final maritalStatus = ["Single", "Married"];

  bool isSelect = false;
  bool _isDataFilled = false;
  bool _validateBasicProfile() {
    // Check all required fields
    if (controller.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter your name');
      return false;
    }

    if (emailController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter your email');
      return false;
    }

    // Email validation
    if (!RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    ).hasMatch(emailController.text.trim())) {
      Fluttertoast.showToast(msg: 'Please enter a valid email');
      return false;
    }

    if (mobileController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter phone number');
      return false;
    }

    if (mobileController.text.trim().length != 10) {
      Fluttertoast.showToast(msg: 'Phone number must be 10 digits');
      return false;
    }

    if (dobController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: 'Please select date of birth');
      return false;
    }

    final selectedGender = context.read<GenderCubit>().state;
    if (selectedGender == null || selectedGender.name == null) {
      Fluttertoast.showToast(msg: 'Please select gender');
      return false;
    }

    final selectedLanguages = context.read<LanguageCubit>().state;
    if (selectedLanguages.isEmpty) {
      Fluttertoast.showToast(msg: 'Please select at least one language');
      return false;
    }

    final selectedMaritalStatus = context.read<MaritalStatusCubit>().state;
    if (selectedMaritalStatus == null || selectedMaritalStatus.name == null) {
      Fluttertoast.showToast(msg: 'Please select marital status');
      return false;
    }

    if (stateController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: 'Please select state');
      return false;
    }

    if (cityController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: 'Please select city');
      return false;
    }

    if (addController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter your address');
      return false;
    }

    return true;
  }
  // NEW: Separate method to fill data ONCE
  void _fillDataOnce(dynamic candidateData) {
    if (_isDataFilled) return; // Already filled, skip

    final candidate = candidateData?.candidate;
    if (candidate == null) return;

    // Fill all text controllers
    controller.text = candidate.name ?? "";
    ageController.text = candidate.age ?? "";
    altMobController.text = candidate.altPhoneNo ?? '';
    stateController.text = candidate.stateName ?? "";
    cityController.text = candidate.cityName ?? "";
    emailController.text = candidate.emailId ?? "";
    addController.text = candidate.address ?? "";
    dobController.text = Helper.formatYyyyMmDdToDdMmYyyy(candidate.dob) ?? '';

    // Set gender
    if (candidate.gender != null) {
      final index = genderList.indexOf(candidate.gender!);
      if (index != -1) {
        context.read<GenderCubit>().update(index, candidate.gender!);
      }
    }

    // Set marital status
    if (candidate.maritalStatus != null) {
      final index = maritalStatus.indexOf(candidate.maritalStatus!);
      if (index != -1) {
        context.read<MaritalStatusCubit>().update(index, candidate.maritalStatus!);
      }
    }

    // Set state
    if (candidate.stateId != null && candidate.stateName != null) {
      context.read<SelectedStateCubit>().update(
        candidate.stateId,
        candidate.stateName!,
      );
    }

    // Set city
    if (candidate.cityId != null && candidate.cityName != null) {
      context.read<SelectedCityCubit>().update(
        candidate.cityId,
        candidate.cityName!,
      );
    }

    // Set languages
    final languageCubit = context.read<LanguageCubit>();
    languageCubit.clearAll();
    int index = 0;
    for (final lang in candidate.languages ?? []) {
      if (lang != null && lang.toString().isNotEmpty) {
        languageCubit.addLanguage(index, lang.toString());
        index++;
      }
    }

    _isDataFilled = true; // Mark as filled
  }
  @override
  void initState() {
    dobController.addListener(() {
      final dobText = dobController.text;

      if (dobText.isNotEmpty) {
        ageController.text = Helper.calculateAgeFromDobString(dobText);
      } else {
        ageController.clear();
      }
    });
    final phoneNo =
        widget.data['mobile'] ?? context.read<AutologinCubit>().mobile;

    if (phoneNo != null) {
      mobileController.text = phoneNo.toString();
    }
    final bool isFromProfile = widget.data['isFromProfile'] == true;
    if (isFromProfile) {
      _fillDataFromCandidate();
    }
    context.read<BasicCubit>().getBasic(context: context, tab: 'basic');
    super.initState();
  }
  @override
  void dispose() {
    controller.dispose();
    mobileController.dispose();
    altMobController.dispose();
    ageController.dispose();
    dobController.dispose();
    addController.dispose();
    cityController.dispose();
    stateController.dispose();
    emailController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: BlocBuilder<BasicCubit, TabsBasicStates>(
          builder: (context, state) {
            final candidateData = state is BasicSuccessState?state.basicTabModel.data:null;
            final languageData = state is BasicSuccessState
                ? state.basicTabModel.data?.languageList
                : [];
            if (candidateData != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _fillDataOnce(candidateData);
              });
            }
//
// controller.text =candidateData?.candidate?.name??"";
// ageController.text =candidateData?.candidate?.age??"";
// altMobController.text =candidateData?.candidate?.altPhoneNo??'';
// stateController.text =candidateData?.candidate?.stateName??"";
// cityController.text =candidateData?.candidate?.cityName??"";
// emailController.text =candidateData?.candidate?.emailId??"";
// addController.text =candidateData?.candidate?.address??"";
//             dobController.text =
//                 Helper.formatYyyyMmDdToDdMmYyyy(candidateData?.candidate?.dob) ?? '';
//             final candidate = candidateData?.candidate;
//             if (candidate?.gender != null) {
//               final index = genderList.indexOf(candidate!.gender!);
//               if (index != -1) {
//                 context.read<GenderCubit>().update(index, candidate.gender!);
//               }
//             }
//
//
//             if (candidate?.maritalStatus != null) {
//               final index = maritalStatus.indexOf(candidate!.maritalStatus!);
//               if (index != -1) {
//                 context
//                     .read<MaritalStatusCubit>()
//                     .update(index, candidate.maritalStatus!);
//               }
//             }
//             if (candidate?.stateId != null && candidate?.stateName != null) {
//               context.read<SelectedStateCubit>().update(
//                 candidate!.stateId,
//                 candidate.stateName!,
//               );
//             }
//
//
//             if (candidate?.cityId != null && candidate?.cityName != null) {
//               context.read<SelectedCityCubit>().update(
//                 candidate!.cityId,
//                 candidate.cityName!,
//               );
//             }
//
//             final languageCubit = context.read<LanguageCubit>();
//             languageCubit.clearAll();
//
//             int index = 0;
//             for (final lang in candidate?.languages ?? []) {
//               if (lang != null && lang.toString().isNotEmpty) {
//                 languageCubit.addLanguage(index, lang.toString());
//                 index++;
//               }
//             }


            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Profile Pic
                Center(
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
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.grey.shade200,
                                      ),
                                      child: Icon(
                                        CupertinoIcons.person_alt_circle,
                                        size: 55,
                                        color: Colors.black,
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
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5,
                              ),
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
                //Name
                BorderTextFields(
                  size: size,
                  controller: controller,
                  fieldTitle: 'Name',
                  hint: 'Enter your full name',
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(right: 4.0),
                    child: Icon(Icons.edit),
                  ),
                ),
                GapV(0.02),
                //email-Id
                BorderTextFields(
                  size: size,
                  controller: emailController,
                  fieldTitle: 'Email-ID',
                  hint: ' Enter your valid email-ID',
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(right: 4.0),
                    child: Icon(Icons.mail_outline),
                  ),
                ),
                GapV(0.02),
                //Phone Number
                BorderTextFields(
                  size: size,
                  controller: mobileController,
                  fieldTitle: 'Phone Number',
                  hint: ' Enter your phone number',
                  prefixIcon: FourteenText(txt: '+91', clr: Colors.black),
                  keyboardType: TextInputType.phone,
                  readOnly: true,
                ),
                GapV(0.02),
                //Alt Phone Number
                BorderTextFields(
                  size: size,
                  controller: altMobController,
                  fieldTitle: 'Alternate Phone No (Optional)',
                  hint: ' Enter your alternate phone number',
                  prefixIcon: FourteenText(txt: '+91', clr: Colors.black),
                  keyboardType: TextInputType.phone,
                ),
                GapV(0.02),
                Row(
                  children: [
                    Expanded(
                      child: BorderTextFields(
                        size: size,
                        controller: dobController,
                        prefixIcon: Icon(Icons.calendar_month, size: 16),
                        fieldTitle: 'Date of Birth',
                        hint: ' dd-mm-yyyy',
                        readOnly: true,

                        onTap: () {
                          Helper().selectDob(context, dobController);
                        },
                      ),
                    ),
                    SizedBox(width: 15),

                    Expanded(
                      child: BorderTextFields(
                        size: size,
                        controller: ageController,
                        fieldTitle: 'Age',
                        hint: 'Enter your age',
                        readOnly: true,
                        keyboardType: TextInputType.phone,
                      ),
                    ),
                  ],
                ),
                GapV(0.02),
                //Gender
                TwelveText(txt: 'Gender', weight: FontWeight.w600),
                GapV(0.02),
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
                //Language known
                TwelveText(txt: 'Language Known', weight: FontWeight.w600),
                GapV(0.01),

                InkWell(
                  onTap: () {
                    context.read<BoolCubit>().setTrue();

                    _openLanguageBottomSheet(context, languageData ?? []);
                  },
                  child: Container(
                    width: size.width,

                    constraints: BoxConstraints(minHeight: size.height * 0.06),
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border(
                        bottom: BorderSide(color: AppColor.appRedClr),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: BlocBuilder<LanguageCubit, List<SelectedItem?>>(
                        builder: (context, languages) {
                          if (languages.isEmpty) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'Select Language',
                                  style: TextStyle(
                                    fontFamily: 'Lato',
                                    color: AppColor.greyColor,
                                    fontSize: getResponsiveFontSize(
                                      context,
                                      0.0115,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: languages.map((lang) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade50,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: Colors.red),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TwelveText(txt: lang!.name!),
                                      const SizedBox(width: 6),
                                      GestureDetector(
                                        onTap: () {
                                          context
                                              .read<LanguageCubit>()
                                              .removeLanguage(lang.id!);
                                        },
                                        child: const Icon(
                                          Icons.close,
                                          size: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                GapV(0.02),
                //Marital Status
                TwelveText(txt: 'Marital Status', weight: FontWeight.w600),
                GapV(0.01),
                BlocBuilder<MaritalStatusCubit, SelectedItem?>(
                  builder: (context, selectedMaritalState) {
                    return Wrap(
                      spacing: width * 0.06,
                      runSpacing: 0,
                      children: List.generate(maritalStatus.length, (index) {
                        return clickListner(
                          borderRadius: 0.01,
                          onTap: () {
                            context.read<MaritalStatusCubit>().update(
                              index,
                              maritalStatus[index],
                            );
                          },
                          child: RadioButton(
                            txt: maritalStatus[index],
                            clickValue: selectedMaritalState?.name ?? '',
                          ),
                        );
                      }),
                    );
                  },
                ),
                //State
                GapV(0.02),

                BorderTextFields(
                  size: size,
                  controller: stateController,
                  fieldTitle: 'State',
                  hint: 'Choose your state',
                  readOnly: true,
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
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(right: 4.0),
                    child: Icon(Icons.location_city_outlined),
                  ),
                ),

                //City
                GapV(0.02),
                BorderTextFields(
                  size: size,
                  controller: cityController,
                  fieldTitle: 'City',
                  hint: 'Choose your city',
                  readOnly: true,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(right: 4.0),
                    child: Icon(CupertinoIcons.map_pin_ellipse),
                  ),
                  onTap: () async {
                    final result = context.read<SelectedStateCubit>().state;
                    if (result != null && result.id != null) {
                      final data = await context.push<CityModel>(
                        RouteName.cityScreen,
                        extra: result.id,
                      );
                      if (data != null) {
                        cityController.text = data.name;
                        context.read<SelectedCityCubit>().update(
                          data.id,
                          data.name,
                        );
                      }
                    } else {
                      Fluttertoast.showToast(msg: 'Please select state first');
                    }
                  },
                ),

                //Full Address
                GapV(0.02),
                BorderTextFields(
                  size: size,
                  controller: addController,
                  fieldTitle: "Address",
                  hint: ' Enter your full address',
                  keyboardType: TextInputType.multiline,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(right: 4.0),
                    child: Icon(CupertinoIcons.home, size: 16),
                  ),
                  maxLines: 2,
                  minLines: 1,
                  maxLength: 100,
                ),
                GapV(0.02),
                //Kyc Status    //Profile Status

                //Button
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: InkWell(
          onTap: () async {
            final candidate = context
                .read<CandidateCubit>()
                .state;
            if (!_validateBasicProfile()) {
              return;
            }

            // Get all required data
            final selectedGender = context.read<GenderCubit>().state?.name;
            final selectedLanguages = context.read<LanguageCubit>().state;
            final selectedMaritalStatus = context
                .read<MaritalStatusCubit>()
                .state
                ?.name;
            final selectedState = context.read<SelectedStateCubit>().state?.id;
            final selectedCity = context.read<SelectedCityCubit>().state?.id;

            final File? pickedImage = context
                .read<ProfilePicCubit>()
                .state
                .imageFile;
            if (pickedImage == null && (candidate?.profileImage==null || candidate!.profileImage.isEmpty)) {

              Fluttertoast.showToast(
                msg: 'Please upload profile image',
                backgroundColor: Colors.red,
              );
              return;
            }


            final languageNames = selectedLanguages
                .map((lang) => lang?.name)
                .where((name) => name != null && name!.isNotEmpty)
                .join(',');

            String? dob = Helper.formatDobForApi(dobController.text.trim());
            debugPrint('🔵 Selected Gender: $selectedGender');
            debugPrint('🔵 Selected Marital Status: $selectedMaritalStatus');
            debugPrint('🔵 Selected dob: $dob');
            debugPrint('🔵 Selected State: $selectedState');
            debugPrint('🔵 Selected City: $selectedCity');

            debugPrint('🔵 Selected Language Names: $languageNames');
            File? profileImage;

            if (pickedImage != null) {
              final compressed = await ImageCompressor.compressImageFile(
                pickedImage,
              );
              profileImage = compressed ?? pickedImage;
            } else {
              profileImage = null;
            }

            context.read<SaveBasicCubit>().saveBasic(
              context: context,
              tab: 'basic',
              name: controller.text.trim(),
              email_id: emailController.text.trim(),
              phone_no: mobileController.text.trim(),
              alt_phone_no: altMobController.text.trim(),
              age: ageController.text.trim(),
              dob: dob??'',
              gender: selectedGender??'',
              marital_status: selectedMaritalStatus.toString(),
              state_id: selectedState.toString() ?? '',
              city_id: selectedCity.toString(),
              address: addController.text.trim(),
              languages: languageNames,
              profileImage: profileImage,
            );
          },
          child: BlocConsumer<SaveBasicCubit, SaveBasicStates>(
            builder: (context, state) {
              final bool isLoading = state is SaveBasicLoadingState;
              return Container(
                width: size.width,
                height: height * 0.065,
                decoration: BoxDecoration(
                  color: AppColor.appRedClr,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: AppColor.white,
                            strokeWidth: 2,
                          ),
                        )
                      : SixteenText(
                          txt: 'Next',
                          clr: AppColor.white,
                          weight: FontWeight.w600,
                        ),
                ),
              );
            },
            listener: (BuildContext context, SaveBasicStates state) {
              if (state is SaveBasicSuccessState) {
                final result = state.commonResponseModel;
                if (result.status == true) {
                  Fluttertoast.showToast(
                    msg: result.message ?? 'Profile saved successfully',

                  );

                  final tabCubit = context.read<TabIndexCubit>();
                  final currentIndex = tabCubit.state;

                  final nextIndex = currentIndex + 1;

                  tabCubit.setIndex(nextIndex);

                  DefaultTabController.of(context).animateTo(nextIndex);




                }

              }
              if (state is SaveBasicErrorState) {
                Fluttertoast.showToast(msg: state.err);
              }
            },
          ),
        ),
      ),
    );
  }

  void _openLanguageBottomSheet(
    BuildContext context,
    List<dynamic> allLanguages,
  ) {
    final size = MediaQuery.of(context).size;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<LanguageCubit, List<SelectedItem?>>(
            builder: (context, selectedLanguages) {
              return SizedBox(
                height: size.height * 0.5,
                child: Column(
                  children: [
                    Container(
                      height: size.height * 0.004,
                      width: size.width * 0.15,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Colors.grey.shade300,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SixteenText(
                          txt: 'Select Language',
                          weight: FontWeight.w600,
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.close, color: AppColor.appRedClr),
                        ),
                      ],
                    ),
                    Expanded(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: allLanguages.length,
                        itemBuilder: (_, index) {
                          final isSelected = selectedLanguages.any(
                            (e) => e?.id == allLanguages.elementAt(index).id,
                          );
                          return CheckboxListTile(
                            checkboxShape: const CircleBorder(),
                            controlAffinity: ListTileControlAffinity.leading,
                            activeColor: AppColor.appRedClr,
                            value: isSelected,
                            title: FourteenText(txt: allLanguages[index].name),
                            onChanged: (value) {
                              if (value == true) {
                                context.read<LanguageCubit>().addLanguage(
                                  allLanguages[index].id,
                                  allLanguages[index].name,
                                );
                              } else {
                                context.read<LanguageCubit>().removeLanguage(
                                  allLanguages[index].id,
                                );
                              }
                            },
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return Divider();
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _fillDataFromCandidate() {
    final candidate = context.read<CandidateCubit>().state;

    if (candidate == null) return;
    controller.text = candidate.name ?? '';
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
