import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/bloc/load_skill/load_skill_cubit.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/screens/KYC/tabs/cooking_skills.dart';
import 'package:zomocook_user/screens/KYC/tabs/social_media.dart';
import 'package:zomocook_user/utils/space.dart';

import '../../bloc/cooking_skills/cooking_skill_cubit.dart';
import '../../bloc/job_pref_load/job_pref_cubit.dart';
import '../../bloc/load_career/load_career_cubit.dart';
import '../../bloc/load_work_exp/load_work_exp_cubit.dart';
import '../../bloc/tabs_bloc/cubit/basic_cubit.dart';
import '../../bloc/text_update_cubit/text_update_cubit.dart';
import '../../routes/route_name.dart';
import '../../utils/app_color.dart';
import 'tabs/basic_profile.dart';
import 'tabs/career_highlights.dart';
import 'tabs/document_upload.dart';
import 'tabs/job_pref.dart';
import 'tabs/photo_gallery.dart';
import 'tabs/work_exp.dart';

class CompleteInfo extends StatefulWidget {
  const CompleteInfo({super.key, required this.data});

  final Map<String, dynamic> data;

  @override
  State<CompleteInfo> createState() => _CompleteInfoState();
}

class _CompleteInfoState extends State<CompleteInfo>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  late List<Widget> tabWidget;
  List<String> tabsName = [
    "Basic Profile",
    "Job Preference",
    "Cooking Skills",
    "Work Experience",
    "Career Highlights",
    "Document Upload",
    "Social Media",
    "Photo Gallery",
  ];

  @override
  void initState() {
    super.initState();

    tabWidget = [
      BasicProfile(data: widget.data),
      JobPreference(),
      CookingSkills(),
      WorkExperience(),
      CareerHighlights(),
      DocumentUpload(),
      SocialMedia(),
      PhotoGallery(),
    ];
    _controller = TabController(length: tabsName.length, vsync: this);

    _controller.addListener(() {
      if (!_controller.indexIsChanging) {
        context.read<TabIndexCubit>().setIndex(_controller.index);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isFromLogin = widget.data['isFromLogin'] == true;
    final bool isFromProfile = widget.data['isFromProfile'] == true;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.appBlueClr,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        surfaceTintColor: AppColor.appBlueClr,
        title: EighteenText(txt: 'Complete Info', clr: AppColor.white),
        leading: IconButton(
          onPressed: () {
            if (isFromProfile == true) {
              context.go(RouteName.dashboard);
            }
            // else if(isFromNotification==true){
            //   context.pushReplacement(RouteName.dashboard);
            // }
            else {
              Fluttertoast.showToast(msg: 'No route available');
            }
          },
          icon: Icon(Icons.arrow_back, color: AppColor.white),
        ),
        actions: [
          BlocBuilder<TabIndexCubit, int>(
            builder: (context, currentIndex) {
              if (currentIndex == 0) {
                context.read<BasicCubit>().getBasic(
                  context: context,
                  tab: 'basic',
                );
              } else if (currentIndex == 1) {
                context.read<JobPrefCubit>().getJob(
                  context: context,
                  tab: 'job',
                );
              } else if (currentIndex == 2) {
                context.read<CookingSkillCubit>().getSkills(
                  context: context,
                  tab: 'skills',
                );

                return IconButton(
                  splashRadius: 2.0,
                  splashColor: AppColor.appRedClr.withOpacity(0.5),
                  color: Colors.grey.shade200,
                  onPressed: () {
                    context.read<SkillSectionCubit>().addSection();
                  },
                  icon: Icon(Icons.add, color: AppColor.white),
                );
              } else if (currentIndex == 3) {
                context.read<LoadSkillCubit>().getSkill(context: context);
                context.read<WorkLoadExpCubit>().getWorkExp(
                  context: context,
                  tab: 'experience',
                );
              } else if (currentIndex == 4) {
                context.read<LoadCareerCubit>().fetchCareer(
                  context: context,
                  tab: 'career',
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: BlocListener<TabIndexCubit, int>(
          listener: (context, index) {
            _controller.animateTo(index);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GapV(0.02),
              TabBar(
                controller: _controller,
                isScrollable: true,
                physics: NeverScrollableScrollPhysics(),
                tabAlignment: TabAlignment.start,
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                padding: EdgeInsets.zero,
                labelPadding: const EdgeInsets.symmetric(horizontal: 14),

                indicatorColor: AppColor.appRedClr,
                dividerColor: Colors.transparent,

                indicatorSize: TabBarIndicatorSize.tab,

                labelColor: AppColor.appRedClr,
                unselectedLabelColor: Colors.black87,

                tabs: tabsName.map((title) => Tab(text: title)).toList(),
              ),
              GapV(0.025),
              Expanded(
                child: TabBarView(
                  controller: _controller,
                  // physics: NeverScrollableScrollPhysics(),
                  children: tabWidget.map((screens) {
                    return screens;
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}






class ImagePreviewScreen extends StatelessWidget {
  final File image;

  const ImagePreviewScreen({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: InteractiveViewer(child: Image.file(image))),
    );
  }
}
