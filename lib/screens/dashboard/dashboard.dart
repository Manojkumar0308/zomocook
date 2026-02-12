import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/bloc/candidate/candidate_cubit.dart';
import 'package:zomocook_user/components/my_app_bar.dart';
import 'package:zomocook_user/data/dashboardCubit/dashboard_cubit.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/screens/dashboard/bottomNav/bar_item.dart';
import 'package:zomocook_user/screens/dashboard/bottomNav/build_nav_bar.dart';
import 'package:zomocook_user/screens/dashboard/home/home_page.dart';
import 'package:zomocook_user/screens/dashboard/browseJob/jobs_page.dart';
import 'package:zomocook_user/screens/dashboard/profile_page.dart';
import 'package:zomocook_user/screens/dashboard/my_application.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/svg_images.dart';

import '../jobfilter/job_filter.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    // _pageController = PageController(initialPage: 0);
    // context.read<DashboardCubit>().updateTab(0);
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final extra = GoRouterState.of(context).extra as Map?;
    final tab = extra?['tab'];

    if (tab != null) {
      context.read<DashboardCubit>().updateTab(tab);
      _pageController.jumpToPage(tab);
    }
  }

  String titleName(DashboardCubit bloc) {
    switch (bloc.state.selectedIndex) {
      case 0:
        return 'Welcome';
      case 1:
        return 'Browse Jobs';
      case 2:
        return 'My Applications';
      case 3:
        return 'Profile';
      default:
        return 'Welcome';
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        systemNavigationBarColor: AppColor.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: BlocListener<DashboardCubit, DashboardState>(
        listener: (context, state) {
          _pageController.jumpToPage(state.selectedIndex);
        },

        child: BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) {
            final bloc = context.read<DashboardCubit>();
            return PopScope(
              canPop: false,
              onPopInvoked: (didPop) {
                if (!mounted) return;
                if (bloc.state.selectedIndex != 0) {
                  bloc.updateTab(0);
                  // bloc.jumpTo(0);
                } else {
                  SystemNavigator.pop();
                }
              },
              child: Scaffold(
                appBar: MyAppBar(
                  txt: titleName(bloc),
                  name:bloc.state.selectedIndex == 0? context.read<CandidateCubit>().state?.name:'',
                  leadingWidth: bloc.state.selectedIndex == 0
                      ? width * 0.15
                      : null,
                  leadingWidget: bloc.state.selectedIndex == 0
                      ? Center(
                          child: Container(
                            width: width * 0.11,
                            height: height * 0.4,

                            margin: EdgeInsets.only(left: width * 0.03),
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColor.white,
                            ),
                            child: Image.asset(AppImages.logo),
                          ),
                        )
                      : IconButton(
                          onPressed: () {
                            if (bloc.state.selectedIndex != 0) {
                              context.read<DashboardCubit>().updateTab(0);
                              _pageController.jumpToPage(0);
                            }
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: AppColor.white,
                            size: getResponsiveFontSize(context, .02),
                          ),
                        ),

                  actions: [
                    IconButton(
                      onPressed: () {
                        context.push(
                          RouteName.notificationPage,
                          extra: {'isFromNotification': false},
                        );
                      },
                      icon: Image.asset(
                        AppImages.bell,
                        color: AppColor.white,
                        height: 20,
                      ),
                    ),
                    if (bloc.state.selectedIndex == 1)
                      IconButton(
                        onPressed: () {
                          showModalBottomSheet(
                            backgroundColor: AppColor.white,
                            context: context,
                            isScrollControlled: true, // allows full height drag
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                            ),
                            builder: (_) => DraggableScrollableSheet(
                              expand: false,
                              initialChildSize: 0.90,
                              minChildSize: 0.5,
                              maxChildSize: 0.95,
                              builder: (context, scrollController) {
                                return JobFilterSheet();
                              },
                            ),
                          );

                        },
                        icon: SvgPicture.asset(
                          SvgImages.filter,
                          colorFilter: ColorFilter.mode(
                            AppColor.white,
                            BlendMode.srcIn,
                          ),

                          height: 23,
                        ),
                      ),
                  ],
                ),
                body: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (index) {
                    context.read<DashboardCubit>().updateTab(index);
                  },
                  children: [
                    HomePage(),
                    JobsPage(),
                    MyApplication(),
                    ProfilePage(),
                  ],
                ),
                bottomNavigationBar: SafeArea(
                  child: Container(
                    color: AppColor.appBlueClr,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 10),
                      child: WaterDropNavBar(
                        backgroundColor: AppColor.appBlueClr,
                  
                        inactiveIconColor: AppColor.greyColor,
                        waterDropColor: AppColor.appBlueClr,
                  
                        onItemSelected: (index) {
                          // bloc.updateTab(index);
                          // bloc.jumpTo(index);
                          context.read<DashboardCubit>().updateTab(index);
                          _pageController.animateToPage(
                            index,
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOutQuad,
                          );
                        },
                        selectedIndex: bloc.state.selectedIndex,
                        barItems: [
                          BarItem(
                            outlinedIcon: SvgImages.home,
                  
                          ),
                          BarItem(
                            outlinedIcon: SvgImages.find_job,
                  
                          ),
                          BarItem(
                            outlinedIcon: SvgImages.my_job,
                  
                          ),
                          BarItem(
                            outlinedIcon: SvgImages.profile,
                  
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
