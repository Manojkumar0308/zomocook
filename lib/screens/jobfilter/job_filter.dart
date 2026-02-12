import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:zomocook_user/bloc/exp_range/exp_range_cubit.dart';
import 'package:zomocook_user/bloc/exp_range/exp_range_states.dart';
import 'package:zomocook_user/bloc/exp_range/model/exp_range_model.dart';
import 'package:zomocook_user/bloc/job_position/job_position_cubit.dart';
import 'package:zomocook_user/bloc/job_position/job_position_states.dart';
import 'package:zomocook_user/bloc/salary_range/salary_range_cubit.dart';
import 'package:zomocook_user/bloc/salary_range/salary_range_model.dart';
import 'package:zomocook_user/bloc/salary_range/salary_range_states.dart';
import 'package:zomocook_user/utils/share_preference.dart';

import '../../bloc/city_list/city_cubit.dart';
import '../../bloc/city_list/city_list_states.dart';
import '../../bloc/city_list/model/city_model.dart';
import '../../bloc/errors/error_States.dart';
import '../../bloc/errors/error_cubit.dart';
import '../../bloc/job_category/job_cat_cubit.dart';
import '../../bloc/job_category/job_cat_state.dart';
import '../../bloc/job_list/job_list_cubit.dart';
import '../../bloc/job_list/job_list_states.dart';
import '../../bloc/job_position/job_pos_model.dart';
import '../../bloc/job_pref_load/job_pref_cubit.dart';
import '../../bloc/job_pref_load/job_pref_states.dart';
import '../../bloc/job_type/job_type_cubit.dart';
import '../../bloc/job_type/job_type_states.dart';
import '../../bloc/text_update_cubit/text_update_cubit.dart';
import '../../components/all_txt.dart';
import '../../components/my_button.dart';
import '../../utils/app_color.dart';
import '../../utils/dimension.dart';
import '../../utils/helper.dart';
import '../../utils/space.dart';
import '../../widgets/common_error_view.dart';
import '../../widgets/customText.dart';

class JobFilterSheet extends StatefulWidget {
  const JobFilterSheet({super.key});

  @override
  State<JobFilterSheet> createState() => _JobFilterSheetState();
}

class _JobFilterSheetState extends State<JobFilterSheet> {
  int selectedIndex = 0;
  bool _didApply = false;

  // Track if preferences are loaded for current tab
  String? _lastLoadedTab;

  // Store filters separately for each tab
  final Map<String, Map<String, dynamic>> _savedFilters = {
    'all': {},
    'saved': {},
  };

  void clearAllFilters() {
    context.read<CityMultiCubit>().clear();
    context.read<JobTypeMultiCubit>().clear();
    context.read<JobCategoryMultiCubit>().clear();
    context.read<JobPosMultiCubit>().clear();
    context.read<SelectExperienceRangeCubit>().clear();
    context.read<SelectSalaryRangeCubit>().clear();
  }

  // Save current filters for a tab
  void _saveCurrentFiltersForTab(String tab) {
    _savedFilters[tab] = {
      'cities': List<CityModel>.from(context.read<CityMultiCubit>().state),
      'jobTypes': List<SelectedItem?>.from(context.read<JobTypeMultiCubit>().state),
      'jobCategories': List<SelectedItem?>.from(context.read<JobCategoryMultiCubit>().state),
      'jobPositions': List<SelectedItem?>.from(context.read<JobPosMultiCubit>().state),
      'experience': context.read<SelectExperienceRangeCubit>().state,
      'salary': context.read<SelectSalaryRangeCubit>().state,
    };
  }

  // Load saved filters for a tab
  void _loadSavedFiltersForTab(String tab) {
    if (!_savedFilters.containsKey(tab) || _savedFilters[tab]!.isEmpty) {
      clearAllFilters();
      return;
    }

    final filters = _savedFilters[tab]!;

    // Restore cities
    final cityCubit = context.read<CityMultiCubit>();
    cityCubit.clear();
    for (final city in (filters['cities'] as List<CityModel>)) {
      cityCubit.add(city);
    }

    // Restore job types
    final jobTypeCubit = context.read<JobTypeMultiCubit>();
    jobTypeCubit.clear();
    for (final jobType in (filters['jobTypes'] as List<SelectedItem?>)) {
      if (jobType != null) {
        jobTypeCubit.add(jobType.id ?? 0, jobType.name ?? '');
      }
    }

    // Restore job categories
    final jobCatCubit = context.read<JobCategoryMultiCubit>();
    jobCatCubit.clear();
    for (final jobCat in (filters['jobCategories'] as List<SelectedItem?>)) {
      if (jobCat != null) {
        jobCatCubit.add(jobCat.id ?? 0, jobCat.name ?? '');
      }
    }

    // Restore job positions
    final jobPosCubit = context.read<JobPosMultiCubit>();
    jobPosCubit.clear();
    for (final jobPos in (filters['jobPositions'] as List<SelectedItem?>)) {
      if (jobPos != null) {
        jobPosCubit.add(jobPos.id ?? 0, jobPos.name ?? '');
      }
    }

    // Restore experience
    final expCubit = context.read<SelectExperienceRangeCubit>();
    final exp = filters['experience'] as SelectedItem?;
    if (exp != null) {
      expCubit.update(exp.id!, exp.name!);
    } else {
      expCubit.clear();
    }

    // Restore salary
    final salaryCubit = context.read<SelectSalaryRangeCubit>();
    final salary = filters['salary'] as SelectedItem?;
    if (salary != null) {
      salaryCubit.update(salary.id!, salary.name!);
    } else {
      salaryCubit.clear();
    }
  }

  List<Widget> _buildFilterChips(BuildContext context) {
    final chips = <Widget>[];

    // Multi-select cities
    final cities = context.watch<CityMultiCubit>().state;
    for (final city in cities) {
      if (city.name != null && city.name.isNotEmpty) {
        chips.add(
          _buildChip(
            city.name,
                () => context.read<CityMultiCubit>().removeById(city.id ?? 0),
          ),
        );
      }
    }

    // Multi-select job types
    final jobTypes = context.watch<JobTypeMultiCubit>().state;
    for (final jobType in jobTypes) {
      if (jobType.name != null && jobType.name!.isNotEmpty) {
        chips.add(
          _buildChip(
            jobType.name??'',
                () => context.read<JobTypeMultiCubit>().removeById(jobType.id ?? 0),
          ),
        );
      }
    }

    // Multi-select job categories
    final jobCats = context.watch<JobCategoryMultiCubit>().state;
    for (final jobCat in jobCats) {
      if (jobCat.name != null && jobCat.name!.isNotEmpty) {
        chips.add(
          _buildChip(
            jobCat.name??'',
                () => context.read<JobCategoryMultiCubit>().removeById(jobCat.id ?? 0),
          ),
        );
      }
    }

    // Multi-select job positions
    final jobPositions = context.watch<JobPosMultiCubit>().state;
    for (final jobPos in jobPositions) {
      if (jobPos.name != null && jobPos.name!.isNotEmpty) {
        chips.add(
          _buildChip(
            jobPos.name??'',
                () => context.read<JobPosMultiCubit>().removeById(jobPos.id ?? 0),
          ),
        );
      }
    }

    // Single-select experience
    final expId = context.watch<SelectExperienceRangeCubit>().state;
    if (expId != null && expId.name != null && expId.name!.isNotEmpty) {
      chips.add(
        _buildChip(expId.name ?? '', () => context.read<SelectExperienceRangeCubit>().clear()),
      );
    }

    // Single-select salary
    final salaryId = context.watch<SelectSalaryRangeCubit>().state;
    if (salaryId != null && salaryId.name != null && salaryId.name!.isNotEmpty) {
      chips.add(
        _buildChip(salaryId.name ?? '', () => context.read<SelectSalaryRangeCubit>().clear()),
      );
    }

    return chips;
  }

  bool _hasAnyFilterSelected(BuildContext context) {
    return context.watch<CityMultiCubit>().state.isNotEmpty ||
        context.watch<JobTypeMultiCubit>().state.isNotEmpty ||
        context.watch<JobCategoryMultiCubit>().state.isNotEmpty ||
        context.watch<JobPosMultiCubit>().state.isNotEmpty ||
        context.watch<SelectExperienceRangeCubit>().state != null ||
        context.watch<SelectSalaryRangeCubit>().state != null;
  }

  final List<String> filters = [
    'City',
    'Job Type',
    'Job Category',
    'Job Position',
    'Experience Range',
    'Salary Range',
  ];

  @override
  void initState() {
    super.initState();

    // Get current job type
    final jobType = context.read<JobListCubit>().jobType;

    // Load appropriate filters based on tab
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (jobType == 'recommended') {
        // Load preferences for recommended tab
        context.read<JobPrefCubit>().getJob(context: context, tab: 'job');
      } else if (jobType == 'all' || jobType == 'saved') {
        // Load saved filters for all/saved tabs
        _loadSavedFiltersForTab(jobType);
      }
    });

    // Load dropdown data
    context.read<JobCatCubit>().jobCatApi(context);
    context.read<JobTypeCubit>().jobTypeApi(context);
    context.read<JobPositionCubit>().jobPositionApi(context);
    context.read<ExperienceRangeCubit>().expRange(context);
    context.read<SalaryRangeCubit>().salaryRange(context);
  }

  void _loadPreferences(dynamic data) {
    final jobType = context.read<JobListCubit>().jobType;

    debugPrint('🔥 Current tab: $jobType');

    // Only load preferences for recommended tab
    if (jobType != 'recommended') {
      debugPrint("Not recommended tab → skipping preference load");
      return;
    }

    // Check if already loaded for this tab
    if (_lastLoadedTab == jobType) {
      debugPrint("Already loaded preferences for $jobType");
      return;
    }

    if (data == null) {
      debugPrint("No preference data available");
      return;
    }

    // Wait for experience and salary data to be ready
    final expState = context.read<ExperienceRangeCubit>().state;
    final salaryState = context.read<SalaryRangeCubit>().state;

    if (expState is! ExperienceRangeSuccessState || salaryState is! SalaryRangeSuccessState) {
      debugPrint("⏳ Waiting for experience/salary data...");
      // Retry after a short delay
      Future.delayed(Duration(milliseconds: 200), () {
        if (mounted) {
          setState(() {
            _loadPreferences(data);
          });
        }
      });
      return;
    }

    debugPrint("✅ Loading preferences for recommended tab...");

    // Clear current filters first
    clearAllFilters();

    /// Load Cities
    final cityCubit = context.read<CityMultiCubit>();
    debugPrint("📍 Cities: ${data.preferredCities?.length ?? 0}");
    for (final e in data.preferredCities ?? []) {
      cityCubit.add(
        CityModel(
          id: e.id,
          name: e.cityName,
          stateId: null,
        ),
      );
    }

    /// Load Job Types
    final jobTypeCubit = context.read<JobTypeMultiCubit>();
    debugPrint("💼 Job Types: ${data.jobType?.length ?? 0}");
    for (final e in data.jobType ?? []) {
      jobTypeCubit.add(e.id ?? 0, e.jobType ?? '');
    }

    /// Load Job Categories
    final jobCatCubit = context.read<JobCategoryMultiCubit>();
    debugPrint("📂 Job Categories: ${data.jobCategory?.length ?? 0}");
    for (final e in data.jobCategory ?? []) {
      jobCatCubit.add(e.id ?? 0, e.name ?? '');
    }

    /// Load Job Positions
    final jobPosCubit = context.read<JobPosMultiCubit>();
    debugPrint("🎯 Job Positions: ${data.jobPositions?.length ?? 0}");
    for (final e in data.jobPositions ?? []) {
      jobPosCubit.add(e.id ?? 0, e.positionName ?? '');
    }

    // Mark as loaded for this tab
    _lastLoadedTab = jobType;
    debugPrint("✅ Preferences loaded successfully for $jobType!");
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final chips = _buildFilterChips(context);
    final currentTab = context.read<JobListCubit>().jobType;

    return WillPopScope(
      onWillPop: () async {
        // Save current filters when closing
        if (currentTab == 'all' || currentTab == 'saved') {
          _saveCurrentFiltersForTab(currentTab);
        }
        return true;
      },
      child: Scaffold(
        bottomNavigationBar: BlocBuilder<JobListCubit, JobListStates>(
          builder: (context, state) {
            final bool hasFilter = _hasAnyFilterSelected(context);
            final bool isLoading = state is JobListLoadingState && _didApply;

            if (state is JobListSuccessState && _didApply) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _didApply = false;

                // Save filters for non-recommended tabs
                if (currentTab == 'all' || currentTab == 'saved') {
                  _saveCurrentFiltersForTab(currentTab);
                }

                Fluttertoast.showToast(msg: "Filters applied");
                Navigator.pop(context);
              });
            }

            final errorState = context.read<ErrorCubit>().state;
            String errorMsg = "Something went wrong";
            if (errorState is ErrorUpdated) {
              errorMsg = errorState.message;
            }

            if (state is JobListErrorState && _didApply) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _didApply = false;
                Fluttertoast.showToast(msg: errorMsg);
              });
            }

            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: InkWell(
                  onTap: (!hasFilter || isLoading)
                      ? null
                      : () {
                    _didApply = true;

                    final cityStr = Helper.idsToCommaString(
                      list: context.read<CityMultiCubit>().state,
                      getId: (e) => e.id ?? 0,
                    );

                    final jobTypeStr = Helper.idsToCommaString(
                      list: context.read<JobTypeMultiCubit>().state,
                      getId: (e) => e.id ?? 0,
                    );

                    final jobCatStr = Helper.idsToCommaString(
                      list: context.read<JobCategoryMultiCubit>().state,
                      getId: (e) => e.id ?? 0,
                    );

                    final jobPosStr = Helper.idsToCommaString(
                      list: context.read<JobPosMultiCubit>().state,
                      getId: (e) => e.id ?? 0,
                    );

                    final expSel = context.read<SelectExperienceRangeCubit>().state;
                    final salarySel = context.read<SelectSalaryRangeCubit>().state;

                    context.read<JobListCubit>().jobList(
                      context,
                      cityStr.isEmpty ? null : cityStr,
                      jobTypeStr.isEmpty ? null : jobTypeStr,
                      jobCatStr.isEmpty ? null : jobCatStr,
                      jobPosStr.isEmpty ? null : jobPosStr,
                      expSel?.id?.toString(),
                      salarySel?.id?.toString(),
                    );
                  },
                  child: Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: hasFilter ? AppColor.appRedClr : AppColor.appRedClr.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: Center(
                      child: isLoading
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                          : CustomText(
                        text: 'Apply Filters',
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColor.white,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        body: SafeArea(
          top: true,
          bottom: true,
          child: BlocListener<JobPrefCubit, JobPrefStates>(
            listener: (context, state) {
              if (state is JobPrefSuccess) {
                _loadPreferences(state.model.data?.candidate);
              }
            },
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                /// HEADER
                Container(
                  color: AppColor.white,
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: 'Apply Filter',
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                      InkWell(
                        onTap: () {
                          // Save filters before closing
                          if (currentTab == 'all' || currentTab == 'saved') {
                            _saveCurrentFiltersForTab(currentTab);
                          }
                          Navigator.pop(context);
                        },
                        child: const Icon(Icons.close),
                      ),
                    ],
                  ),
                ),

                /// SELECTED CHIPS (Scrollable if needed)
                if (chips.isNotEmpty)
                  Container(
                    color: AppColor.white,
                    constraints: BoxConstraints(maxHeight: 150),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Wrap(spacing: 8, runSpacing: 2, children: chips),
                            ),
                            TextButton(
                              onPressed: clearAllFilters,
                              child: Text(
                                'Clear All',
                                style: TextStyle(
                                  color: AppColor.appRedClr,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                SizedBox(height: 10),

                /// FILTER TABS + CONTENT (Fixed Height with Internal Scrolling)
                Expanded(
                  child: Container(
                    color: AppColor.white,
                    child: Row(
                      children: [
                        /// LEFT FILTER TABS (Scrollable)
                        Container(
                          width: size.width * 0.28,
                          child: ListView.builder(
                            itemCount: filters.length,
                            itemBuilder: (context, index) {
                              final isSelected = selectedIndex == index;
                              return InkWell(
                                onTap: () {
                                  if (filters[index] == 'City' && SharePreference.getStateId.isEmpty) {
                                    Fluttertoast.showToast(msg: 'Please select state first');
                                    return;
                                  }
                                  setState(() {
                                    selectedIndex = index;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 5),
                                  color: isSelected
                                      ? AppColor.appBlueClr.withOpacity(0.1)
                                      : Colors.transparent,
                                  child: CustomText(
                                    text: filters[index],
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    textAlign: TextAlign.center,
                                    color: isSelected ? AppColor.appRedClr : Colors.black,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        /// RIGHT FILTER CONTENT (Scrollable)
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border(
                                left: BorderSide(color: Colors.grey.shade300, width: 1),
                              ),
                            ),
                            child: _buildSelectedFilter(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectedFilter() {
    switch (selectedIndex) {
      case 0:
        return CityFilterWidget();
      case 1:
        return JobTypeFilterWidget();
      case 2:
        return JobCategory();
      case 3:
        return JobPosition();
      case 4:
        return ExperienceRange(
          onSelect: (id, name) => context.read<SelectExperienceRangeCubit>().update(id, name),
        );
      case 5:
        return SalaryRange(
          onSelect: (id, name) => context.read<SelectSalaryRangeCubit>().update(id, name),
        );
      default:
        return const Placeholder();
    }
  }

  Widget _buildChip(String label, VoidCallback onDelete) {
    return Chip(
      label: Text(label, style: TextStyle(fontSize: 10, color: AppColor.white)),
      deleteIcon: Icon(Icons.close, size: 16, color: AppColor.white),
      onDeleted: onDelete,
      backgroundColor: AppColor.appRedClr,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: AppColor.appBlueClr.withOpacity(0.3)),
      ),
    );
  }
}

// Rest of the widgets remain the same...
// (CityFilterWidget, JobTypeFilterWidget, JobCategory, JobPosition, ExperienceRange, SalaryRange)

// ==================== CITY FILTER - MULTI SELECT ====================
class CityFilterWidget extends StatefulWidget {
  const CityFilterWidget({super.key});

  @override
  State<CityFilterWidget> createState() => _CityFilterWidgetState();
}

class _CityFilterWidgetState extends State<CityFilterWidget> {
  final searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CityListCubit>().fetchCities(
        context: context,
        keyword: '',
        type: false,
        stateId: SharePreference.getStateId,
      );
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 100) {
        context.read<CityListCubit>().loadMoreCities(
          context: context,
          keyword: searchController.text,
          type: false,
          stateId: SharePreference.getStateId,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Search Box
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Container(
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: TextField(
              controller: searchController,
              cursorColor: Colors.black,
              cursorWidth: 1.2,
              cursorHeight: 15,
              onChanged: (value) {
                context.read<CityListCubit>().fetchCities(
                  context: context,
                  keyword: value,
                  type: false,
                  stateId: SharePreference.getStateId,
                );
              },
              style: TextStyle(fontSize: 13),
              decoration: InputDecoration(
                hintText: "Search City",
                hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                prefixIcon: Icon(Icons.search, size: 20),
                prefixIconConstraints: BoxConstraints(minWidth: 40),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ),

        /// City List
        Expanded(
          child: BlocBuilder<CityListCubit, CityListState>(
            builder: (context, state) {
              if (state is CityListLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is CityListLoaded) {
                final cities = state.cities;

                if (cities.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/buildings.png', height: 100),
                        SizedBox(height: 10),
                        Text("No cities found!"),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  controller: _scrollController,
                  itemCount: state.isLoadingMore ? cities.length + 1 : cities.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    if (index >= cities.length) {
                      return const Padding(
                        padding: EdgeInsets.all(12),
                        child: Center(
                          child: SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      );
                    }

                    final city = cities[index];

                    return BlocBuilder<CityMultiCubit, List<CityModel>>(
                      builder: (context, selectedCities) {
                        final bool isSelected = selectedCities.any((c) => c.id == city.id);

                        return ListTile(
                          dense: true,
                          leading: const Icon(CupertinoIcons.map_pin_ellipse, size: 20),
                          trailing: isSelected
                              ? Icon(Icons.check_circle, color: Colors.green, size: 19)
                              : Container(
                            height: 18,
                            width: 18,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey, width: 1),
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          title: CustomText(text: city.name, fontSize: 12),
                          onTap: () {
                            context.read<CityMultiCubit>().toggle(city);
                          },
                        );
                      },
                    );
                  },
                );
              }

              if (state is CityListError) {
                return Center(child: Text(state.message));
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}

// ==================== JOB TYPE FILTER - MULTI SELECT ====================
class JobTypeFilterWidget extends StatelessWidget {
  const JobTypeFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<JobTypeCubit, JobTypeState>(
      builder: (context, state) {
        if (state is JobTypeSuccessState) {
          return ListView.separated(
            padding: const EdgeInsets.all(10),
            itemCount: state.jobTypeResponse.data!.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final data = state.jobTypeResponse.data![index];

              return BlocBuilder<JobTypeMultiCubit, List<SelectedItem?>>(
                builder: (context, selectedItems) {
                  final bool isSelected = selectedItems.any((item) => item?.id == data.id);

                  return ListTile(
                    dense: true,
                    title: Text(data.jobType, style: const TextStyle(fontSize: 13)),
                    trailing: isSelected
                        ? const Icon(Icons.check_circle, color: Colors.green, size: 19)
                        : Container(
                      height: 18,
                      width: 18,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onTap: () {
                      context.read<JobTypeMultiCubit>().toggle(data.id, data.jobType);
                    },
                  );
                },
              );
            },
          );
        }

        if (state is JobTypeLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }

        return const SizedBox();
      },
    );
  }
}

// ==================== JOB CATEGORY FILTER - MULTI SELECT ====================
class JobCategory extends StatelessWidget {
  const JobCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<JobCatCubit, JobCatState>(
      builder: (context, state) {
        if (state is JobCatSuccessState) {
          return ListView.separated(
            padding: const EdgeInsets.all(10),
            itemCount: state.jobCatResponse.data!.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final data = state.jobCatResponse.data![index];

              return BlocBuilder<JobCategoryMultiCubit, List<SelectedItem?>>(
                builder: (context, selectedItems) {
                  final bool isSelected = selectedItems.any((item) => item?.id == data.id);

                  return ListTile(
                    dense: true,
                    title: Text(data.name.toString(), style: const TextStyle(fontSize: 13)),
                    trailing: isSelected
                        ? const Icon(Icons.check_circle, color: Colors.green, size: 19)
                        : Container(
                      height: 18,
                      width: 18,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onTap: () {
                      context.read<JobCategoryMultiCubit>().toggle(data.id!.toInt(), data.name.toString());
                    },
                  );
                },
              );
            },
          );
        }

        if (state is JobCatLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }

        return const SizedBox();
      },
    );
  }
}

// ==================== JOB POSITION FILTER - MULTI SELECT ====================
class JobPosition extends StatelessWidget {
  const JobPosition({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<JobPositionCubit, JobPositionStates>(
      builder: (context, state) {
        if (state is JobPositionSuccessState) {
          final List<JobPositionData> data = state.jobPositionModel.data ?? [];

          return ListView.separated(
            padding: const EdgeInsets.all(10),
            itemCount: data.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final JobPositionData item = data[index];

              return BlocBuilder<JobPosMultiCubit, List<SelectedItem?>>(
                builder: (context, selectedItems) {
                  final bool isSelected = selectedItems.any((pos) => pos?.id == item.id);

                  return ListTile(
                    dense: true,
                    title: Text(item.positionName ?? '', style: const TextStyle(fontSize: 13)),
                    trailing: isSelected
                        ? const Icon(Icons.check_circle, color: Colors.green, size: 19)
                        : Container(
                      height: 18,
                      width: 18,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onTap: () {
                      context.read<JobPosMultiCubit>().toggle(item.id!, item.positionName ?? '');
                    },
                  );
                },
              );
            },
          );
        }

        if (state is JobPositionLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }

        return const SizedBox();
      },
    );
  }
}

// ==================== EXPERIENCE RANGE - SINGLE SELECT ====================
class ExperienceRange extends StatelessWidget {
  const ExperienceRange({super.key, this.onSelect});
  final Function(int id, String name)? onSelect;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExperienceRangeCubit, ExperienceRangeState>(
      builder: (context, state) {
        if (state is ExperienceRangeSuccessState) {
          final List<ExperienceRangeData> data = state.experienceRangeModel.data ?? [];

          return ListView.separated(
            padding: const EdgeInsets.all(10),
            itemCount: data.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final ExperienceRangeData item = data[index];
              return BlocBuilder<SelectExperienceRangeCubit, SelectedItem?>(
                builder: (context, selectedItem) {
                  final bool isSelected = selectedItem != null && selectedItem.id == item.id;

                  return ListTile(
                    dense: true,
                    title: Text(
                      '${item.experienceFrom} - ${item.experienceTo} ${item.type}',
                      style: const TextStyle(fontSize: 13),
                    ),
                    trailing: isSelected
                        ? const Icon(Icons.check_circle, color: Colors.green, size: 19)
                        : Container(
                      height: 18,
                      width: 18,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onTap: () {
                      final cubit = context.read<SelectExperienceRangeCubit>();
                      if (cubit.state?.id == item.id) {
                        cubit.clear();
                      } else {
                        cubit.update(
                          item.id!,
                          '${item.experienceFrom} - ${item.experienceTo} ${item.type}',
                        );
                        onSelect?.call(
                          item.id!,
                          '${item.experienceFrom} - ${item.experienceTo} ${item.type}',
                        );
                      }
                    },
                  );
                },
              );
            },
          );
        }

        if (state is ExperienceRangeLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }

        return const SizedBox();
      },
    );
  }
}

// ==================== SALARY RANGE - SINGLE SELECT ====================
class SalaryRange extends StatelessWidget {
  const SalaryRange({super.key, this.onSelect});
  final Function(int id, String name)? onSelect;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SalaryRangeCubit, SalaryRangeStates>(
      builder: (context, state) {
        if (state is SalaryRangeSuccessState) {
          final List<SalaryRangeData> data = state.salaryRangeModel.data ?? [];

          return ListView.separated(
            padding: const EdgeInsets.all(10),
            itemCount: data.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final SalaryRangeData item = data[index];
              return BlocBuilder<SelectSalaryRangeCubit, SelectedItem?>(
                builder: (context, selectedItem) {
                  final bool isSelected = selectedItem != null && selectedItem.id == item.id;

                  return ListTile(
                    dense: true,
                    title: Text(
                      '₹${item.salaryRangeFrom} - ₹${item.salaryRangeTo}',
                      style: const TextStyle(fontSize: 13),
                    ),
                    trailing: isSelected
                        ? const Icon(Icons.check_circle, color: Colors.green, size: 19)
                        : Container(
                      height: 18,
                      width: 18,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onTap: () {
                      final cubit = context.read<SelectSalaryRangeCubit>();
                      if (cubit.state?.id == item.id) {
                        cubit.clear();
                      } else {
                        cubit.update(
                          item.id!,
                          '₹${item.salaryRangeFrom} - ₹${item.salaryRangeTo}',
                        );
                        onSelect?.call(
                          item.id!,
                          '₹${item.salaryRangeFrom} - ₹${item.salaryRangeTo}',
                        );
                      }
                    },
                  );
                },
              );
            },
          );
        }

        if (state is SalaryRangeLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }

        return const SizedBox();
      },
    );
  }
}