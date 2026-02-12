import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/bloc/load_work_exp/load_work_exp_model.dart';
import 'package:zomocook_user/bloc/load_work_exp/load_work_state.dart';
import 'package:zomocook_user/bloc/save_work_exp/save_work_exp_state.dart';

import '../../../bloc/education_form/education_cubit.dart';
import '../../../bloc/education_form/education_state.dart';
import '../../../bloc/load_work_exp/load_work_exp_cubit.dart';
import '../../../bloc/save_work_exp/save_work_exp_cubit.dart';
import '../../../bloc/work_experience/work_exp_cubit.dart';
import '../../../bloc/work_experience/work_experience_state.dart';
import '../../../components/all_txt.dart';
import '../../../components/border_line_fields.dart';
import '../../../components/reusable_dropdown.dart';
import '../../../utils/app_color.dart';
import '../../../utils/space.dart';
import '../../../widgets/loader_widget.dart';

class WorkExperience extends StatefulWidget {
  const WorkExperience({super.key});

  @override
  State<WorkExperience> createState() => _WorkExperienceState();
}

class _WorkExperienceState extends State<WorkExperience> {
  TextEditingController workPlaceController = TextEditingController();
  TextEditingController roleController = TextEditingController();
  TextEditingController jobProController = TextEditingController();
  TextEditingController shortDetController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController eduFromController = TextEditingController();
  TextEditingController eduToController = TextEditingController();
  TextEditingController eduShortDetController = TextEditingController();
  TextEditingController workExpController = TextEditingController();
  TextEditingController companyController = TextEditingController();
  TextEditingController expTypeController = TextEditingController();
  TextEditingController reasonController = TextEditingController();

  bool _hasPrefilledData = false;
  bool _isInitialLoad = true;

  List<WorkplaceTypeList> _workplaceList = [];
  List<PositionList> _positionList = [];

  @override
  void initState() {
    super.initState();
    // Load data in initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WorkLoadExpCubit>().getWorkExp(
        context: context,
        tab: 'experience',
      );
    });
  }

  void prefillWorkEdu(Data? data) {
    if (data == null || _hasPrefilledData) return;

    // Use postFrameCallback to ensure UI is built before prefilling
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final candidate = data.candidate;
      if (candidate != null) {
        companyController.text = candidate.prevCompanyName ?? '';
        workPlaceController.text = candidate.prevWorkplaceType ?? '';
        roleController.text = candidate.prevRole ?? '';
        workExpController.text = candidate.prevWorkDuration ?? '';
        expTypeController.text = candidate.prevWorkDurationType ?? '';
        reasonController.text = candidate.prevReason ?? '';
      }

      final workCubit = context.read<WorkExperienceCubit>();
      final eduCubit = context.read<EducationCubit>();

      /// ================= WORK EXPERIENCE =================
      final workList = data.workExperiences ?? [];

      if (workList.isNotEmpty) {
        workCubit.clearAll();

        for (final exp in workList) {
          workCubit.addSection();
          final index = workCubit.state.list.length - 1;
          final item = workCubit.state.list[index];

          item.companyName.text = exp.title ?? ''; // Company / Restaurant
          item.position.text = exp.position ?? ''; // Position
          item.from.text = exp.fromDuration ?? '';
          item.to.text = exp.toDuration ?? '';
          item.jobProfile.text = exp.detail ?? '';
          item.shortDetail.text = exp.detail ?? '';
        }
      }

      /// ================= EDUCATION =================
      final eduList = data.eduExperiences ?? [];

      if (eduList.isNotEmpty) {
        eduCubit.clearAll();

        for (final exp in eduList) {
          eduCubit.addSection();
          final index = eduCubit.state.list.length - 1;
          final item = eduCubit.state.list[index];

          item.title.text = exp.title ?? '';
          item.from.text = exp.fromDuration ?? '';
          item.to.text = exp.toDuration ?? '';
          item.shortDetail.text = exp.detail ?? '';
        }
      }

      _hasPrefilledData = true;
      _isInitialLoad = false;
    });
  }

  Map<String, dynamic> collectWorkEducationData(BuildContext context) {
    final workCubit = context.read<WorkExperienceCubit>();
    final eduCubit = context.read<EducationCubit>();

    // Work Experience
    List<Map<String, String>> workList = [];
    for (var item in workCubit.state.list) {
      workList.add({
        "title": item.position.text.trim(), // Position
        "detail": item.jobProfile.text.trim(), // Job Profile
        "from_duration": item.from.text.trim(),
        "to_duration": item.to.text.trim(),
      });
    }

    // Education
    List<Map<String, String>> eduList = [];
    for (var item in eduCubit.state.list) {
      eduList.add({
        "title": item.title.text.trim(),
        "detail": item.shortDetail.text.trim(),
        "from_duration": item.from.text.trim(),
        "to_duration": item.to.text.trim(),
      });
    }

    // Last/Previous Company info
    Map<String, String> prevCompany = {
      "prev_company_name": companyController.text.trim(),
      "prev_workplace_type": workPlaceController.text.trim(),
      "prev_role": roleController.text.trim(),
      "prev_work_duration": workExpController.text.trim(),
      "prev_work_duration_type": expTypeController.text.trim(),
    };

    // Final JSON
    return {
      ...prevCompany,
      "experience": {"Work": workList, "Education": eduList},
    };
  }

  bool validateWorkAndEducation(BuildContext context) {
    final workCubit = context.read<WorkExperienceCubit>();
    final eduCubit = context.read<EducationCubit>();

    if (companyController.text.trim().isEmpty) {
      Fluttertoast.showToast(
        msg: "Please select company/restaurant name for work",
      );
      return false;
    }
    if (workPlaceController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: "Please select workplace");
      return false;
    }

    if (roleController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: "Please select your role worked as");
      return false;
    }
    if (workExpController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: "Please select your work experience");
      return false;
    }

    if (expTypeController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: "Please select your experience type");
      return false;
    }
    if (reasonController.text.trim().isEmpty) {
      Fluttertoast.showToast(msg: "Please select your reason");
      return false;
    }

    // Validate Work Experience
    for (int i = 0; i < workCubit.state.list.length; i++) {
      final item = workCubit.state.list[i];

      if (item.position.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Please select position for work");
        return false;
      }

      if (item.from.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Please enter from duration for work");
        return false;
      }

      if (item.to.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Please enter to duration for work");
        return false;
      }

      if (item.jobProfile.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Please enter job profile for work");
        return false;
      }
    }

    // Validate Education
    for (int i = 0; i < eduCubit.state.list.length; i++) {
      final item = eduCubit.state.list[i];

      if (item.title.text.trim().isEmpty) {
        Fluttertoast.showToast(
          msg: "Please enter education title for education",
        );
        return false;
      }

      if (item.from.text.trim().isEmpty) {
        Fluttertoast.showToast(
          msg: "Please enter from duration for education",
        );
        return false;
      }

      if (item.to.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Please enter to duration for education");
        return false;
      }
      if (item.shortDetail.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Please enter education short detail");
        return false;
      }
    }

    // All valid
    return true;
  }

  Widget _buildLoadingSkeleton() {
    return Column(
      children: List.generate(
        10,
            (index) => Skeletonizer(
          enabled: true,
          enableSwitchAnimation: true,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
            height: 45,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.grey.shade200,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocListener<WorkLoadExpCubit, WorkLoadExpState>(
      listener: (context, state) {
        if (state is WorkLoadExpError) {
          Fluttertoast.showToast(msg: state.err);
        }
        if (state is WorkLoadExpSuccess && !_hasPrefilledData) {
          // Store dropdown data and prefill
          _workplaceList = state.workExperienceLoadModel.data?.workplaceTypeList ?? [];
          _positionList = state.workExperienceLoadModel.data?.positionList ?? [];
          prefillWorkEdu(state.workExperienceLoadModel.data);
        }
      },
      child: Scaffold(
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Static content that doesn't rebuild
              TwelveText(
                txt: 'Last/Previous Company',
                weight: FontWeight.w600,
              ),
              GapV(0.02),
              Container(
                width: size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BorderTextFields(
                        size: size,
                        fieldTitle: 'Company/Restaurant Name',
                        hint: 'Enter Company/Restaurant Name',
                        controller: companyController,
                        keyboardType: TextInputType.multiline,
                        maxLength: 50,
                      ),
                      GapV(0.02),
                      ReusableDropdown(
                        size: size,
                        title: 'Workplace Type',
                        hint: 'Select workplace',
                        controller: workPlaceController,
                        items: _workplaceList,
                        disabledIds: [],
                      ),
                      GapV(0.02),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () async {
                                final selected = await showDialog<String>(
                                  context: context,
                                  builder: (context) {
                                    final size = MediaQuery.of(context).size;
                                    return Dialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      insetPadding: EdgeInsets.symmetric(
                                        horizontal: size.width * 0.15,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          const SizedBox(height: 15),
                                          FourteenText(
                                            txt: "Select Experience Type",
                                            weight: FontWeight.w600,
                                          ),
                                          const Divider(),
                                          ListTile(
                                            title: FourteenText(txt: "Years"),
                                            onTap: () {
                                              Navigator.pop(context, "Years");
                                            },
                                          ),
                                          const Divider(height: 0.2),
                                          ListTile(
                                            title: FourteenText(txt: "Months"),
                                            onTap: () {
                                              Navigator.pop(context, "Months");
                                            },
                                          ),
                                          const SizedBox(height: 10),
                                        ],
                                      ),
                                    );
                                  },
                                );

                                if (selected != null) {
                                  expTypeController.text = selected;
                                }
                              },
                              child: AbsorbPointer(
                                child: BorderTextFields(
                                  size: size,
                                  fieldTitle: 'Experience Type',
                                  hint: 'Select experience type',
                                  controller: expTypeController,
                                  readOnly: true,
                                  suffixIcon: const Icon(Icons.arrow_drop_down),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 15),
                          Expanded(
                            child: BorderTextFields(
                              size: size,
                              fieldTitle: 'Work Experience',
                              hint: 'Total Experience',
                              controller: workExpController,
                            ),
                          ),
                        ],
                      ),
                      GapV(0.02),
                      ReusableDropdown(
                        size: size,
                        title: 'Role Worked As',
                        hint: 'Select role',
                        controller: roleController,
                        items: _positionList,
                        disabledIds: [],
                      ),
                      GapV(0.02),
                      BorderTextFields(
                        size: size,
                        fieldTitle: 'Reason of leaving',
                        hint: 'Enter reason...',
                        maxLength: 180,
                        controller: reasonController,
                        keyboardType: TextInputType.multiline,
                        minLines: 1,
                        maxLines: 5,
                      ),
                    ],
                  ),
                ),
              ),
              GapV(0.02),

              // Dynamic Work Experience Section
              _buildWorkExperienceSection(size),
              GapV(0.02),

              // Dynamic Education Section
              _buildEducationSection(size),
              GapV(0.04),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: BlocConsumer<SaveWorkExpCubit, SaveWorkExpStates>(
            builder: (context, state) {
              final bool isLoading = state is SaveWorkExpLoadingState;
              return InkWell(
                splashColor: Colors.red.shade200,
                radius: 50,
                onTap: () {
                  bool isValid = validateWorkAndEducation(context);

                  if (!isValid) return;
                  final formData = collectWorkEducationData(context);

                  // Extract previous company info
                  final prevCompany = formData;

                  // Extract experience lists
                  final workExp = formData['experience']['Work'] as List<Map<String, String>>;
                  final eduExp = formData['experience']['Education'] as List<Map<String, String>>;

                  // Call saveExpCubit with real data
                  context.read<SaveWorkExpCubit>().saveExpCubit(
                    context: context,
                    tab: 'experience',
                    prev_company_name: prevCompany['prev_company_name'] ?? '',
                    prev_workplace_type: prevCompany['prev_workplace_type'] ?? '',
                    prev_role: prevCompany['prev_role'] ?? '',
                    prev_work_duration: prevCompany['prev_work_duration'] ?? '',
                    prev_work_duration_type: prevCompany['prev_work_duration_type'] ?? '',
                    prev_reason: reasonController.text.trim(),
                    expTitle: workExp.map((e) => e['title'] ?? '').toList(),
                    expDetail: workExp.map((e) => e['detail'] ?? '').toList(),
                    positions: workExp.map((e) => e['title'] ?? '').toList(),
                    fromDuration: workExp.map((e) => e['from_duration'] ?? '').toList(),
                    toDuration: workExp.map((e) => e['to_duration'] ?? '').toList(),
                    eduTitle: eduExp.map((e) => e['title'] ?? '').toList(),
                    eduDetail: eduExp.map((e) => e['detail'] ?? '').toList(),
                    edufromDuration: eduExp.map((e) => e['from_duration'] ?? '').toList(),
                    edutoDuration: eduExp.map((e) => e['to_duration'] ?? '').toList(),
                  );
                },
                child: Container(
                  width: size.width,
                  height: size.height * 0.065,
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
                ),
              );
            },
            listener: (BuildContext context, SaveWorkExpStates state) {
              if (state is SaveWorkExpErrorState) {
                Fluttertoast.showToast(msg: state.err);
              }
              if (state is SaveWorkExpSuccessState) {
                // Reload fresh data after successful save
                context.read<WorkLoadExpCubit>().getWorkExp(
                  context: context,
                  tab: 'experience',
                );
                // Reset prefilled flag to allow new data to be loaded
                _hasPrefilledData = false;
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildWorkExperienceSection(Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TwelveText(txt: 'Work Experience', weight: FontWeight.w600),
            InkWell(
              splashColor: AppColor.appRedClr.withOpacity(0.5),
              radius: 15,
              onTap: () {
                context.read<WorkExperienceCubit>().addSection();
              },
              child: Icon(Icons.add_circle, color: AppColor.appRedClr),
            ),
          ],
        ),
        GapV(0.02),
        // Dynamic work exp fields
        BlocBuilder<WorkExperienceCubit, WorkExperienceState>(
          builder: (context, state) {
            return Column(
              children: List.generate(state.list.length, (index) {
                final item = state.list[index];

                return Stack(
                  children: [
                    Container(
                      width: size.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            ReusableDropdown(
                              size: size,
                              title: 'Position',
                              hint: 'Select position',
                              controller: item.position,
                              items: _positionList,
                              disabledIds: context
                                  .read<WorkExperienceCubit>()
                                  .getSelectedPositionIdsExcept(
                                index,
                                _positionList,
                              ),
                            ),
                            GapV(0.02),
                            Row(
                              children: [
                                Expanded(
                                  child: BorderTextFields(
                                    size: size,
                                    fieldTitle: 'From Duration',
                                    hint: 'e.g.Jan 2021',
                                    controller: item.from,
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: BorderTextFields(
                                    size: size,
                                    fieldTitle: 'To Duration',
                                    hint: 'e.g.Dec 2023/Present',
                                    controller: item.to,
                                  ),
                                ),
                              ],
                            ),
                            GapV(0.02),
                            BorderTextFields(
                              size: size,
                              fieldTitle: 'Job Profile',
                              hint: 'Enter job profile',
                              maxLength: 50,
                              controller: item.jobProfile,
                            ),
                            GapV(0.02),
                            BorderTextFields(
                              size: size,
                              fieldTitle: 'Short Detail (Optional)',
                              hint: 'Enter short detail',
                              maxLength: 180,
                              controller: item.shortDetail,
                              keyboardType: TextInputType.multiline,
                              minLines: 1,
                              maxLines: 5,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (index != 0)
                      Positioned(
                        right: 8,
                        top: 5,
                        child: InkWell(
                          splashColor: AppColor.appRedClr.withOpacity(0.5),
                          radius: 15,
                          onTap: () {
                            context.read<WorkExperienceCubit>().removeSection(index);
                          },
                          child: Icon(
                            Icons.remove_circle,
                            color: AppColor.appRedClr,
                          ),
                        ),
                      ),
                  ],
                );
              }),
            );
          },
        ),
      ],
    );
  }

  Widget _buildEducationSection(Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TwelveText(txt: 'Education', weight: FontWeight.w600),
            InkWell(
              splashColor: AppColor.appRedClr.withOpacity(0.5),
              radius: 15,
              onTap: () {
                context.read<EducationCubit>().addSection();
              },
              child: Icon(Icons.add_circle, color: AppColor.appRedClr),
            ),
          ],
        ),
        GapV(0.02),
        BlocBuilder<EducationCubit, EducationState>(
          builder: (context, state) {
            return Column(
              children: List.generate(state.list.length, (index) {
                final item = state.list[index];
                return Stack(
                  children: [
                    Container(
                      width: size.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            BorderTextFields(
                              size: size,
                              fieldTitle: 'Title',
                              hint: 'e.g.12th CBSE Board',
                              controller: item.title,
                            ),
                            GapV(0.02),
                            Row(
                              children: [
                                Expanded(
                                  child: BorderTextFields(
                                    size: size,
                                    fieldTitle: 'From Duration',
                                    hint: 'e.g. 2018',
                                    controller: item.from,
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: BorderTextFields(
                                    size: size,
                                    fieldTitle: 'To Duration',
                                    hint: 'e.g. 2018',
                                    controller: item.to,
                                  ),
                                ),
                              ],
                            ),
                            GapV(0.02),
                            BorderTextFields(
                              size: size,
                              fieldTitle: 'Short Detail',
                              hint: 'e.g. Passed with 80%',
                              controller: item.shortDetail,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (index != 0)
                      Positioned(
                        right: 8,
                        top: 5,
                        child: InkWell(
                          splashColor: AppColor.appRedClr.withOpacity(0.5),
                          radius: 15,
                          onTap: () {
                            context.read<EducationCubit>().removeSection(index);
                          },
                          child: Icon(
                            Icons.remove_circle,
                            color: AppColor.appRedClr,
                          ),
                        ),
                      ),
                  ],
                );
              }),
            );
          },
        ),
      ],
    );
  }
}