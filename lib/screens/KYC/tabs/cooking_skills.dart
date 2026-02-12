import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:zomocook_user/bloc/cooking_skills/cooking_skills_states.dart';
import 'package:zomocook_user/bloc/load_skill/load_skill_states.dart';

import '../../../bloc/cooking_skills/cooking_skill_cubit.dart';
import '../../../bloc/cooking_skills/cooking_skills_model.dart';
import '../../../bloc/cooking_skills/skills_by_cat.dart';

import '../../../bloc/load_skill/load_skill_cubit.dart';
import '../../../bloc/load_skill/load_skill_model.dart';
import '../../../bloc/save_skill/save_skill_cubit.dart';
import '../../../bloc/save_skill/save_skill_states.dart';
import '../../../bloc/text_update_cubit/text_update_cubit.dart';
import '../../../components/all_txt.dart';
import '../../../components/list_widget.dart';
import '../../../components/reusable_dropdown.dart';
import '../../../utils/app_color.dart';
import '../../../utils/space.dart';
import '../multiselect_widget.dart';

class CookingSkills extends StatefulWidget {
  const CookingSkills({super.key});

  @override
  State<CookingSkills> createState() => _CookingSkillsState();
}

class _CookingSkillsState extends State<CookingSkills> {
  TextEditingController skillCategory = TextEditingController();

  @override
  void initState() {
    context.read<LoadSkillCubit>().getSkill(context: context);
    context.read<CookingSkillCubit>().getSkills(
      context: context,
      tab: 'skills',
    );
    super.initState();
  }

  void showCookingSheet(
    BuildContext context,
    List<CookingPreferenceList> cookPrefList,
  ) {
    final items = cookPrefList
        .map((e) => SelectedItem(id: e.id ?? 0, name: e.name ?? ''))
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return BlocProvider.value(
          value: context.read<CookingPrefMultiCubit>(),
          child: SafeArea(
            child: MultiSelectBottomSheet(
              items: items,
              getSelected: (context) =>
                  context.watch<CookingPrefMultiCubit>().state,
              onToggle: (context, item) => context
                  .read<CookingPrefMultiCubit>()
                  .toggle(item.id!, item.name!),
              onDone: (selected) {
                final cubit = context.read<CookingPrefMultiCubit>();
                for (final item in selected) {
                  cubit.add(item.id ?? 0, item.name ?? '');
                }
              },
              title: 'Cooking Preference',
              shortDesc: 'Select your cooking preference',
            ),
          ),
        );
      },
    );
  }

  void showSkillsSheet(
    BuildContext context,
    List<Datum> cookSkillData,
    SkillCatMultiCubit cubit,
  ) {
    final items = cookSkillData
        .map((e) => SelectedItem(id: e.id ?? 0, name: e.skillName ?? ''))
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return BlocProvider.value(
          value: cubit,
          child: SafeArea(
            child: MultiSelectBottomSheet(
              items: items,
              getSelected: (context) =>
                  context.watch<SkillCatMultiCubit>().state,
              onToggle: (context, item) => context
                  .read<SkillCatMultiCubit>()
                  .toggle(item.id!, item.name!),
              onDone: (_) {},
              title: 'Cooking Skills',
              shortDesc: 'Select your cooking skills',
            ),
          ),
        );
      },
    );
  }

  // Prefill method similar to JobPreference
  void prefillData(Candidate? data, BuildContext context) {
    if (data == null) return;

    // Clear previous data first
    final prefCubit = context.read<CookingPrefMultiCubit>();
    final skillSectionCubit = context.read<SkillSectionCubit>();

    prefCubit.clear();
    skillSectionCubit.clearAllSections();

    // 1. Prefill Cooking Preferences
    final cookingPrefs = data.cookingPreference ?? [];
    for (var pref in cookingPrefs) {
      prefCubit.add(pref.id ?? 0, pref.menuName ?? '');
    }

    // 2. Prefill Skill Categories and Skills
    final skillCategories = data.skillCategories ?? [];
    final skills = data.skills ?? [];

    if (skillCategories.isNotEmpty) {
      // Create sections for each skill category
      for (var skillCat in skillCategories) {
        // Add a new section for this category
        skillSectionCubit.addNewSection();

        // Get the last section index
        final sections = skillSectionCubit.state;
        if (sections.isNotEmpty) {
          final lastIndex = sections.length - 1;

          // Select the category in the dropdown
          skillSectionCubit.selectCategory(lastIndex, skillCat);

          // Find skills for this category
          final categorySkills = skills
              .where((skill) => skill.categoryId == skillCat.id)
              .toList();

          // Add skills to the category's multi cubit
          final section = skillSectionCubit.state[lastIndex];

          // Trigger skills fetch to load all available skills for this category
          section.skillByCatCubit.getSkills(
            context: context,
            id: skillCat.id.toString(),
          );
          for (var skill in categorySkills) {
            section.skillCatMultiCubit.add(skill.id ?? 0, skill.name ?? '');
          }
        }
      }
    }

    // If no skill categories but there are skills, create at least one section
    if (skillCategories.isEmpty && skills.isNotEmpty) {
      // Create at least one section
      if (skillSectionCubit.state.isEmpty) {
        skillSectionCubit.addNewSection();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocConsumer<LoadSkillCubit, LoadSkillStates>(
      builder: (context, state) {
        if (state is LoadSkillLoading) {
          return const CookingSkillsShimmer();
        }

        return BlocBuilder<CookingSkillCubit, CookingSkillsStates>(
          builder: (context, cookingSkillState) {
            List<CookingPreferenceList> visibleCookingPrefs = [];
            final skillCategoryList =
                (cookingSkillState is CookingSkillSuccess &&
                    visibleCookingPrefs.isEmpty)
                ? cookingSkillState.model.data?.skillCategoryList ?? []
                : [];
            final prefs = cookingSkillState is CookingSkillSuccess
                ? cookingSkillState.model.data?.cookingPreferenceList ?? []
                : [];

            return Scaffold(
              bottomNavigationBar: SafeArea(
                child: BlocConsumer<SaveSkillCubit, SaveSkillStates>(
                  builder: (context, saveState) {
                    final bool isLoading = saveState is SaveSkillLoadingState;
                    return GestureDetector(
                      onTap: () {
                        final sectionCubit = context.read<SkillSectionCubit>();
                        final skillsMap = sectionCubit.buildSkillsMap();
                        final skillCategoryString = sectionCubit
                            .buildSkillCategoryString();

                        final cookingPrefString = context
                            .read<CookingPrefMultiCubit>()
                            .state
                            .map((e) => e.id.toString())
                            .join(',');

                        if (cookingPrefString.isEmpty) {
                          Fluttertoast.showToast(
                            msg: "Select cooking preference",
                          );
                          return;
                        }

                        if (skillCategoryString.isEmpty) {
                          Fluttertoast.showToast(msg: "Select skill category");
                          return;
                        }

                        if (skillsMap.isEmpty) {
                          Fluttertoast.showToast(
                            msg: "Select at least one skill",
                          );
                          return;
                        }

                        context.read<SaveSkillCubit>().saveSkill(
                          context: context,
                          tab: 'skills',
                          cooking_preference: cookingPrefString,
                          skill_category: skillCategoryString,
                          skills: skillsMap,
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
                  listener: (BuildContext context, SaveSkillStates state) {
                    if (state is SaveSkillErrorState) {
                      Fluttertoast.showToast(msg: state.err);
                    }
                    if (state is SaveSkillSuccessState) {
                      context.read<SkillSectionCubit>().emit([
                        SkillSectionModel(),
                      ]);
                      context.read<CookingPrefMultiCubit>().emit([]);
                      context.read<LoadSkillCubit>().getSkill(context: context);
                    }
                  },
                ),
              ),
              body: SingleChildScrollView(
                child: BlocBuilder<SkillSectionCubit, List<SkillSectionModel>>(
                  builder: (context, sections) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GapV(0.01),
                        TwelveText(
                          txt: 'Cooking Preference',
                          weight: FontWeight.w600,
                        ),
                        GapV(0.01),
                        BlocBuilder<CookingSkillCubit, CookingSkillsStates>(
                          builder: (context, state) {
                            return InkWell(
                              onTap: () {
                                if (state is CookingSkillSuccess) {
                                  showCookingSheet(
                                    context,
                                    state.model.data?.cookingPreferenceList ??
                                        [],
                                  );
                                }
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
                                    bottom: BorderSide(
                                      color: AppColor.appRedClr,
                                    ),
                                  ),
                                ),
                                child:
                                    BlocBuilder<
                                      CookingPrefMultiCubit,
                                      List<SelectedItem>
                                    >(
                                      builder: (context, selectedPrefs) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 10.0,
                                            horizontal: 10,
                                          ),
                                          child: Wrap(
                                            spacing: 8,
                                            runSpacing: 8,
                                            children: selectedPrefs.map((cook) {
                                              return MultiSelectOptWidget(
                                                txt: cook.name ?? '',
                                                onRemove: () {
                                                  context
                                                      .read<
                                                        CookingPrefMultiCubit
                                                      >()
                                                      .removeById(cook.id ?? 0);
                                                },
                                              );
                                            }).toList(),
                                          ),
                                        );
                                      },
                                    ),
                              ),
                            );
                          },
                        ),
                        GapV(0.02),
                        Column(
                          children: List.generate(sections.length, (index) {
                            final section = sections[index];
                            final selectedIds = context
                                .read<SkillSectionCubit>()
                                .getSelectedCategoryIds();

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GapV(0.02),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: ReusableDropdown(
                                        size: size,
                                        title: 'Skills Category',
                                        hint: 'Select category',
                                        controller: TextEditingController(
                                          text: section.selectedCategoryName,
                                        ),
                                        items: skillCategoryList,
                                        onChanged: (val) {
                                          context
                                              .read<SkillSectionCubit>()
                                              .selectCategory(index, val);

                                          section.skillByCatCubit.getSkills(
                                            context: context,
                                            id: val.id.toString(),
                                          );
                                        },
                                        disabledIds: selectedIds,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    if (index == 0)
                                      BlocBuilder<
                                        SkillByCatCubit,
                                        SkillByCatStates
                                      >(
                                        builder: (context, state) {
                                          return InkWell(
                                            onTap: () {
                                              context
                                                  .read<SkillSectionCubit>()
                                                  .resetSection(index);
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                top: 25.0,
                                              ),
                                              child: Container(
                                                width: size.width * 0.10,
                                                height: size.height * 0.055,
                                                decoration: BoxDecoration(
                                                  color: AppColor.appRedClr,
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                                child: Center(
                                                  child: Icon(
                                                    Icons.refresh_rounded,
                                                    size: 18,
                                                    color: AppColor.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    if (index != 0)
                                      InkWell(
                                        onTap: () {
                                          context
                                              .read<SkillSectionCubit>()
                                              .removeSection(index);
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            top: 25.0,
                                          ),
                                          child: Container(
                                            width: size.width * 0.10,
                                            height: size.height * 0.055,
                                            decoration: BoxDecoration(
                                              color: AppColor.appRedClr,
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: Center(
                                              child: Icon(
                                                Icons.remove,
                                                color: AppColor.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                if (section.showSkills) ...[
                                  GapV(0.02),
                                  TwelveText(
                                    txt: 'Skills',
                                    weight: FontWeight.w600,
                                  ),
                                  GapV(0.01),
                                  BlocBuilder<
                                    SkillByCatCubit,
                                    SkillByCatStates
                                  >(
                                    bloc: section.skillByCatCubit,
                                    builder: (context, state) {
                                      if (state is! SkillByCatSuccess) {
                                        return const SizedBox();
                                      }

                                      final apiSkills = state.model.data ?? [];

                                      return BlocBuilder<
                                        SkillCatMultiCubit,
                                        List<SelectedItem>
                                      >(
                                        bloc: section.skillCatMultiCubit,
                                        builder: (context, selectedSkills) {
                                          return InkWell(
                                            onTap: () {
                                              showSkillsSheet(
                                                context,
                                                apiSkills,
                                                section.skillCatMultiCubit,
                                              );
                                            },
                                            child: Container(
                                              width: size.width,
                                              constraints: BoxConstraints(
                                                minHeight: size.height * 0.06,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColor.white,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                border: Border(
                                                  bottom: BorderSide(
                                                    color: AppColor.appRedClr,
                                                  ),
                                                ),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 10.0,
                                                      horizontal: 10,
                                                    ),
                                                child: Wrap(
                                                  spacing: 8,
                                                  runSpacing: 8,
                                                  children: selectedSkills.map((
                                                    skill,
                                                  ) {
                                                    return MultiSelectOptWidget(
                                                      txt: skill.name ?? '',
                                                      onRemove: () {
                                                        section
                                                            .skillCatMultiCubit
                                                            .removeById(
                                                              skill.id ?? 0,
                                                            );
                                                      },
                                                    );
                                                  }).toList(),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ],
                                GapV(0.02),
                              ],
                            );
                          }),
                        ),
                        GapV(0.02),
                      ],
                    );
                  },
                ),
              ),
            );
          },
        );
      },
      listener: (BuildContext context, LoadSkillStates state) {
        if (state is LoadSkillSuccess) {
          final candidate = state.model.data?.candidate;

          prefillData(candidate, context);
        }
        if (state is LoadSkillError) {
          Fluttertoast.showToast(msg: state.err);
        }
      },
    );
  }
}

class CookingSkillsShimmer extends StatelessWidget {
  const CookingSkillsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            children: List.generate(10, (index) {
              return Skeletonizer(
                enabled: true,
                enableSwitchAnimation: true,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  width: size.width,
                  height: 55,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
