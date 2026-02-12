import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/dimension.dart';

import '../data/dashboardCubit/dashboard_cubit.dart';
import '../utils/space.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String txt;
  final List<Widget>? actions;
  final bool? centerTitle;
  final Widget? leadingWidget;
  final double? leadingWidth;
  final bool? isLogin;
  final bool? isFromProfile;
  final bool? isFromHome;
  final bool? isFromNotification;
  final String? name;
  final bool? isUpcoming;
  final bool? isNotificationPage;
  final bool? isDemoSchedule;
  final bool? isReschedule;
  const MyAppBar({
    super.key,
    required this.txt,
    this.actions,
    this.centerTitle,
    this.leadingWidget,
    this.leadingWidth,
    this.isLogin = true,
    this.isFromProfile = false,
    this.isFromNotification,
    this.name,
    this.isFromHome = false,
    this.isUpcoming = false,
    this.isNotificationPage = false,
    this.isDemoSchedule = false,
    this.isReschedule=false,
  });

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<DashboardCubit>();
    return AppBar(
      backgroundColor: AppColor.appBlueClr,
      elevation: 0,
      centerTitle: centerTitle ?? false,
      surfaceTintColor: AppColor.appBlueClr,
      leadingWidth: leadingWidth,
      // Title always uses txt
      title:
          (bloc.state.selectedIndex == 0 &&
              isUpcoming == false &&
              isNotificationPage == false &&
              isDemoSchedule == false &&
              isReschedule == false)
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EighteenText(txt: txt, clr: AppColor.white),
                // GapV(0.01),
                FourteenText(txt: name ?? '', clr: AppColor.white),
              ],
            )
          : EighteenText(txt: txt, clr: AppColor.white),

      // Correct leading logic
      leading:
          leadingWidget ??
          ((isLogin == true || isFromProfile == true)
              ? IconButton(
                  onPressed: () {
                    if (isFromProfile == true) {
                      context.go(RouteName.dashboard);
                    } else if (isFromNotification == true) {
                      context.pushReplacement(RouteName.dashboard);
                    } else {
                      context.pop();
                    }
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: AppColor.white,
                    size: getResponsiveFontSize(context, .02),
                  ),
                )
              : const SizedBox.shrink()),

      actions: actions,
      automaticallyImplyLeading: false,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
