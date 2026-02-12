import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/utils/utils.dart';
import 'package:zomocook_user/widgets/customText.dart';
import '../bloc/notifications/model/notification_model.dart';
import '../bloc/notifications/notification_cubit.dart';
import '../bloc/notifications/notification_states.dart';
import '../components/all_txt.dart';
import '../components/my_app_bar.dart';
import '../components/notification_container.dart';
import '../utils/app_color.dart';
import '../utils/app_images.dart';
import '../utils/cache_images.dart';
import '../widgets/common_error_view.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key, required this.isFromNotification});
  final bool isFromNotification;

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  @override
  void initState() {
    context.read<NotificationCubit>().notifications(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: MyAppBar(
        txt: 'Notification',
        centerTitle: true,
        isNotificationPage: true,
        isFromNotification: widget.isFromNotification,
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<NotificationCubit>().notifications(context);
          },
          child: BlocConsumer<NotificationCubit, NotificationStates>(
            builder: (context, state) {
              final isLoading = state is NotificationLoadingState;
              if (state is NotificationSuccessState &&
                  state.notificationList.data.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppImages.noNotification,
                        height: height * 0.2,
                      ),
                      // const SizedBox(height: 5),
                      const FourteenText(
                        txt: 'No notifications found',
                        weight: FontWeight.w600,
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () {
                          context.read<NotificationCubit>().notifications(
                            context,
                          );
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CustomText(
                              text: 'Retry',
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColor.appRedClr,
                            ),
                            SizedBox(width: 2),
                            Icon(
                              Icons.refresh,
                              color: AppColor.appRedClr,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }

              final notifications = state is NotificationSuccessState
                  ? state.notificationList.data
                  : List.generate(10, (_) => null);

              if (state is NotificationErrorState) {
                return Center(
                  child: CommonErrorView(
                    message: 'Failed to load notification',
                    onRetry: () {
                      context.read<NotificationCubit>().notifications(context);
                    },
                  ),
                );
              }

              return Skeletonizer(
                enableSwitchAnimation: isLoading,
                enabled: isLoading,
                child: ListView.builder(
                  itemCount: notifications.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.symmetric(
                    vertical: height * 0.02,
                    horizontal: width * 0.03,
                  ),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = notifications[index];

                    return Padding(
                      padding: EdgeInsets.only(bottom: height * 0.02),
                      child: NotificationContainer(
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (item?.image != null &&
                                    item!.image!.isNotEmpty)
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: GestureDetector(
                                      onTap: (){
                                        openImageInBrowser(item.image.toString());
                                      },
                                      child: CacheImages(
                                        img: item.image??'',
                                        height: 50,
                                        width: 50,
                                        boxFit: BoxFit.cover,
                                        errorWidget: (_, _, _) =>
                                            Image.asset(AppImages.logo),
                                      ),
                                    ),
                                  )
                                else
                                  CircleAvatar(
                                    radius: 25,
                                    backgroundImage: AssetImage(AppImages.logo),
                                  ),
                                SizedBox(width: width * 0.02),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      FourteenText(
                                        txt: item?.title ?? '----',
                                        weight: FontWeight.w700,
                                      ),
                                      FourteenText(
                                        txt: item?.shortDetail ?? '----',
                                      ),
                                      SizedBox(height: 2),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TwelveText(
                                txt: item?.createdAt ?? '----',
                                clr: AppColor.greyColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },

            listener: (BuildContext context, NotificationStates state) {},
          ),
        ),
      ),
    );
  }
}
