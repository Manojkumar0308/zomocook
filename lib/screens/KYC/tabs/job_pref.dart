import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:zomocook_user/bloc/job_category/job_cat_state.dart';
import 'package:zomocook_user/bloc/job_position/job_position_cubit.dart';
import 'package:zomocook_user/bloc/job_position/job_position_states.dart';
import 'package:zomocook_user/bloc/job_pref_load/job_pref_states.dart';
import 'package:zomocook_user/bloc/save_job_pref/save_job_cubit.dart';
import 'package:zomocook_user/bloc/save_job_pref/save_job_pref_states.dart';
import 'package:zomocook_user/bloc/tabs_bloc/states/tabs_states.dart';

import '../../../bloc/city_list/city_cubit.dart';
import '../../../bloc/city_list/city_list_states.dart';
import '../../../bloc/city_list/model/city_model.dart';
import '../../../bloc/job_category/job_cat_cubit.dart';
import '../../../bloc/job_category/job_cat_model.dart';
import '../../../bloc/job_position/job_pos_model.dart';
import '../../../bloc/job_pref_load/job_pref_cubit.dart';
import '../../../bloc/job_pref_load/job_pref_model.dart';
import '../../../bloc/job_type/job_type_cubit.dart';
import '../../../bloc/job_type/job_type_model.dart';
import '../../../bloc/job_type/job_type_states.dart';
import '../../../bloc/tabs_bloc/cubit/basic_cubit.dart';
import '../../../bloc/text_update_cubit/text_update_cubit.dart';
import '../../../components/all_txt.dart';
import '../../../components/border_line_fields.dart';
import '../../../components/list_widget.dart';
import '../../../utils/app_color.dart';
import '../../../utils/dimension.dart';
import '../../../utils/helper.dart';
import '../../../utils/space.dart';
import '../../../widgets/city_multi_select_sheet.dart';

class JobPreference extends StatefulWidget {
  const JobPreference({super.key});

  @override
  State<JobPreference> createState() => _JobPreferenceState();
}

class _JobPreferenceState extends State<JobPreference> {
  final jobCategoryController = TextEditingController();
  final jobTypeController = TextEditingController();
  final preferredJobController = TextEditingController();
  final expTypeController = TextEditingController();
  final jobCityController = TextEditingController();
  final curSalController = TextEditingController();
  final expSalController = TextEditingController();
  final expController = TextEditingController();

  bool showJobTypeList = false;
  void validateAndPrint() {
    final jobCat = context.read<JobCategoryMultiCubit>().state;
    final jobType = context.read<JobTypeMultiCubit>().state;
    final jobPos = context.read<JobPosMultiCubit>().state;
    final cities = context.read<CityMultiCubit>().state;

    if (jobCat.isEmpty) {
      showToast("Select Job Category");
      return;
    }
    if (jobType.isEmpty) {
      showToast("Select Job Type");
      return;
    }
    if (jobPos.isEmpty) {
      showToast("Select Preferred Job");
      return;
    }
    if (cities.isEmpty) {
      showToast("Select Job City");
      return;
    }
    if (curSalController.text.isEmpty) {
      showToast("Enter Current Salary");
      return;
    }
    if (expSalController.text.isEmpty) {
      showToast("Enter Expected Salary");
      return;
    }
    if (expTypeController.text.isEmpty) {
      showToast("Select Experience Type");
      return;
    }
    if (expController.text.isEmpty) {
      showToast("Enter Total Experience");
      return;
    }

    /// 🔥 Build API format strings
    final jobCategoryStr = Helper.idsToCommaString(
      list: jobCat,
      getId: (e) => e.id ?? 0,
    );

    final jobTypeStr = Helper.idsToCommaString(
      list: jobType,
      getId: (e) => e.id ?? 0,
    );

    final jobPosStr = Helper.idsToCommaString(
      list: jobPos,
      getId: (e) => e.id ?? 0,
    );

    final cityStr = Helper.idsToCommaString(
      list: cities,
      getId: (e) => e.id ?? 0,
    );

    /// 🔥 FINAL BODY LIKE API NEEDS
    final body = {
      "job_category": jobCategoryStr,
      "job_type": jobTypeStr,
      "preferred_cities": cityStr,
      "job_positions": jobPosStr,
      "current_salary": curSalController.text.trim(),
      "expected_salary": expSalController.text.trim(),
      "total_experience": expController.text.trim(),
      "experience_type": expTypeController.text.trim(),
    };

    debugPrint("FINAL API BODY → $body");
    context.read<SaveJobCubit>().saveJob(
      context: context,
      tab: 'job',
      job_category: jobCategoryStr,
      job_type: jobTypeStr,
      preferred_cities: cityStr,
      job_positions: jobPosStr,
      current_salary: curSalController.text.trim(),
      expected_salary: expSalController.text.trim(),
      total_experience: expController.text.trim(),
      experience_type: expTypeController.text.trim(),
    );
  }

  void showToast(String msg) {
    Fluttertoast.showToast(msg: msg);
  }

  void prefillData(Candidate? data) {
    if (data == null) return;

    /// Controllers
    curSalController.text = data.currentSalary ?? '';
    expSalController.text = data.expectedSalary ?? '';
    expController.text = data.totalExperience ?? '';
    expTypeController.text = data.experienceType ?? '';

    /// Job Category
    final jobCatCubit = context.read<JobCategoryMultiCubit>();
    jobCatCubit.clear();
    for (final e in data.jobCategory ?? []) {
      jobCatCubit.add(e.id ?? 0, e.name ?? '');
    }

    /// Job Type
    final jobTypeCubit = context.read<JobTypeMultiCubit>();
    jobTypeCubit.clear();
    for (final e in data.jobType ?? []) {
      jobTypeCubit.add(e.id ?? 0, e.jobType ?? '');
    }

    /// Job Position
    final jobPosCubit = context.read<JobPosMultiCubit>();
    jobPosCubit.clear();
    for (final e in data.jobPositions ?? []) {
      jobPosCubit.add(e.id ?? 0, e.positionName ?? '');
    }

    /// Cities
    final cityCubit = context.read<CityMultiCubit>();
    cityCubit.clear();
    for (final e in data.preferredCities ?? []) {
      cityCubit.add(
        CityModel(
          id: e.id,
          name: e.cityName,
          stateId:null ,
        ),
      );
    }
  }


  @override
  void initState() {
    super.initState();
    context.read<JobPrefCubit>().getJob(context: context, tab: 'job');
    context.read<JobCatCubit>().jobCatApi(context);
    context.read<JobTypeCubit>().jobTypeApi(context);
    context.read<JobPositionCubit>().jobPositionApi(context);
    context.read<CityListCubit>().fetchCities(
      context: context,
      keyword: '',
      type: false,
      stateId: "",
    );
  }

  void showJobTypeSheet(BuildContext context, List<JobTypeData> jobTypes) {
    final items = jobTypes
        .map((e) => SelectedItem(id: e.id ?? 0, name: e.jobType ?? ''))
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return BlocProvider.value(
          value: context.read<JobTypeMultiCubit>(),
          child: SafeArea(
            child: MultiSelectBottomSheet(
              items: items,
              initialSelectedIds: [],
              getSelected: (context) => context.watch<JobTypeMultiCubit>().state,
            
              onToggle: (context, item) =>
                  context.read<JobTypeMultiCubit>().toggle(item.id!, item.name!),
            
              onDone: (selected) {
                final cubit = context.read<JobTypeMultiCubit>();
                for (final item in selected) {
                  cubit.add(item.id ?? 0, item.name ?? '');
                }
              },
              title: 'Job Type',
              shortDesc: 'Select your preferred job types',
            ),
          ),
        );
      },
    );
  }

  void showJobCatSheet(BuildContext context, List<JobCategoryData> jobCat) {
    final items = jobCat
        .map((e) => SelectedItem(id: e.id ?? 0, name: e.name ?? ''))
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return BlocProvider.value(
          value: context.read<JobCategoryMultiCubit>(),
          child: SafeArea(
            child: MultiSelectBottomSheet(
              items: items,
            
              getSelected: (context) =>
                  context.watch<JobCategoryMultiCubit>().state,
            
              onToggle: (context, item) => context
                  .read<JobCategoryMultiCubit>()
                  .toggle(item.id!, item.name!),
            
              onDone: (selected) {
                final cubit = context.read<JobCategoryMultiCubit>();
                for (final item in selected) {
                  cubit.add(item.id ?? 0, item.name ?? '');
                }
              },
              title: 'Job category',
              shortDesc: 'Select your preferred job categories',
            ),
          ),
        );
      },
    );
  }

  void showJobPosSheet(BuildContext context, List<JobPositionData> jobPos) {
    final items = jobPos
        .map((e) => SelectedItem(id: e.id ?? 0, name: e.positionName ?? ''))
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return BlocProvider.value(
          value: context.read<JobPosMultiCubit>(),
          child: SafeArea(
            child: MultiSelectBottomSheet(
              items: items,
              initialSelectedIds: [],
              getSelected: (context) => context.watch<JobPosMultiCubit>().state,
            
              onToggle: (context, item) =>
                  context.read<JobPosMultiCubit>().toggle(item.id!, item.name!),
            
              onDone: (selected) {
                final cubit = context.read<JobPosMultiCubit>();
                for (final item in selected) {
                  cubit.add(item.id ?? 0, item.name ?? '');
                }
              },
              title: 'Job Positions',
              shortDesc: 'Select your preferred job positions',
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SingleChildScrollView(
        child: BlocConsumer<JobPrefCubit,JobPrefStates>(
            listener: (context, state) {
              if (state is JobPrefSuccess) {
                prefillData(state.model.data?.candidate);
              }
            },
          builder: (context,state) {
           final data = state is JobPrefSuccess?state.model.data?.candidate:null;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ---------------- JOB CATEGORY ----------------
                TwelveText(txt: 'Job Category', weight: FontWeight.w600),
                GapV(0.01),
                BlocBuilder<JobCatCubit, JobCatState>(
                  builder: (context, state) {
                    return InkWell(
                      onTap: () {
                        if (state is JobCatSuccessState) {
                          showJobCatSheet(context, state.jobCatResponse.data ?? []);
                        }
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
                          child:
                              BlocBuilder<
                                JobCategoryMultiCubit,
                                List<SelectedItem?>
                              >(
                                builder: (context, jobCat) {
                                  if (jobCat.isEmpty) {
                                    return Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Select job type',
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
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10.0,
                                    ),
                                    child: Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      children: jobCat.map((cat) {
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
                                              TwelveText(txt: cat?.name ?? ''),
                                              const SizedBox(width: 6),
                                              GestureDetector(
                                                onTap: () {
                                                  context
                                                      .read<JobCategoryMultiCubit>()
                                                      .removeById(cat?.id ?? 0);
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
                    );
                  },
                ),

                GapV(0.02),

                /// ---------------- JOB TYPE ----------------
                TwelveText(txt: 'Job Type', weight: FontWeight.w600),
                GapV(0.01),
                BlocBuilder<JobTypeCubit, JobTypeState>(
                  builder: (context, state) {
                    return InkWell(
                      onTap: () {
                        if (state is JobTypeSuccessState) {
                          showJobTypeSheet(
                            context,
                            state.jobTypeResponse.data ?? [],
                          );
                        }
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
                          child:
                              BlocBuilder<JobTypeMultiCubit, List<SelectedItem?>>(
                                builder: (context, jobType) {
                                  if (jobType.isEmpty) {
                                    return Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Select job type',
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
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10.0,
                                    ),
                                    child: Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      children: jobType.map((type) {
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
                                              TwelveText(txt: type?.name ?? ''),
                                              const SizedBox(width: 6),
                                              GestureDetector(
                                                onTap: () {
                                                  context
                                                      .read<JobTypeMultiCubit>()
                                                      .removeById(type?.id ?? 0);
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
                    );
                  },
                ),

                GapV(0.02),

                /// ---------------- PREFERRED JOB ----------------
                TwelveText(txt: 'Preferred Job', weight: FontWeight.w600),
                GapV(0.01),
                BlocBuilder<JobPositionCubit, JobPositionStates>(
                  builder: (context, state) {
                    return InkWell(
                      onTap: () {
                        if (state is JobPositionSuccessState) {
                          showJobPosSheet(
                            context,
                            state.jobPositionModel.data ?? [],
                          );
                        }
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
                          child: BlocBuilder<JobPosMultiCubit, List<SelectedItem?>>(
                            builder: (context, jobPos) {
                              if (jobPos.isEmpty) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Select job positions',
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
                                  children: jobPos.map((pos) {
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
                                          TwelveText(txt: pos?.name ?? ''),
                                          const SizedBox(width: 6),
                                          GestureDetector(
                                            onTap: () {
                                              context
                                                  .read<JobCategoryMultiCubit>()
                                                  .removeById(pos?.id ?? 0);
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
                    );
                  },
                ),

                GapV(0.02),

                /// ---------------- CITY ----------------
                TwelveText(txt: 'Job City', weight: FontWeight.w600),
                GapV(0.01),

                BlocBuilder<CityListCubit, CityListState>(
                  builder: (context, state) {
                    if (state is CityListLoaded) {
                      return InkWell(
                        onTap: () {
                          showCitySheet(context);
                        },
                        child: Container(
                          width: size.width,
                          constraints: BoxConstraints(
                            minHeight: size.height * 0.06,
                          ),
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border(
                              bottom: BorderSide(color: AppColor.appRedClr),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14.0),
                            child: BlocBuilder<CityMultiCubit, List<CityModel>>(
                              builder: (context, cities) {
                                if (cities.isEmpty) {
                                  return Row(
                                    children: [
                                      Text(
                                        'Select job cities',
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
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10.0,
                                  ),
                                  child: Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: cities.map((city) {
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
                                            TwelveText(txt: city.name ?? ''),
                                            const SizedBox(width: 6),
                                            GestureDetector(
                                              onTap: () {
                                                context
                                                    .read<CityMultiCubit>()
                                                    .removeById(city.id ?? 0);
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
                      );
                    }

                    return SizedBox.shrink();
                  },
                ),

                GapV(0.02),
                /// ---------------- EXPERIENCE TYPE ----------------
                InkWell(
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
                            horizontal: size.width * 0.15, // responsive width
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

                GapV(0.02),

                /// ---------------- EXPERIENCE ----------------
                BorderTextFields(
                  size: size,
                  fieldTitle: 'Total Experience',
                  hint: 'e.g. Months/Years',
                  controller: expController,
                  keyboardType: TextInputType.number,
                ),

                GapV(0.02),
                /// ---------------- SALARY ----------------
                Row(
                  children: [
                    Expanded(
                      child: BorderTextFields(
                        size: size,
                        fieldTitle: 'Current Salary/month',
                        hint: 'Current Salary',
                        controller: curSalController,
                        keyboardType: TextInputType.number,
                        prefixIcon: TwelveText(txt: '₹', weight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: BorderTextFields(
                        size: size,
                        fieldTitle: 'Expected Salary/month',
                        hint: 'Expected Salary',
                        controller: expSalController,
                        keyboardType: TextInputType.number,
                        prefixIcon: TwelveText(txt: '₹', weight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),

                GapV(0.02),
                GapV(0.02),



              ],
            );
          }
        ),
      ),

      /// ---------------- NEXT BUTTON ----------------
      bottomNavigationBar: SafeArea(
        child: BlocConsumer<SaveJobCubit, SaveJobPrefStates>(
          builder: (context, state) {
            final bool isLoading = state is SaveJobPrefLoadingState;
            return InkWell(
              onTap: () {
                validateAndPrint();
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
                            strokeWidth: 2,
                            color: AppColor.white,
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
          }, listener: (BuildContext context, SaveJobPrefStates state) {
            if(state is SaveJobPrefErrorState){
              Fluttertoast.showToast(msg: state.err);
            }
        },
        ),
      ),
    );
  }
}
