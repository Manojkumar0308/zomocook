import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/my_app_bar.dart';
import 'package:zomocook_user/components/my_button.dart';
import 'package:zomocook_user/components/my_field.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/space.dart';
import 'package:zomocook_user/utils/svg_images.dart';
import 'package:zomocook_user/widgets/customText.dart';

import '../bloc/web_settings/web_setting_cubit.dart';
import '../bloc/web_settings/web_settings_state.dart';
import '../data/helper/helper_cubit.dart';
import '../utils/helper.dart';
import 'loaders/support_shimmer.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final controller = TextEditingController();

    return BlocListener<WebSettingCubit, WebSettingsState>(
      listener: (context, state) {
        if (state is WebSettingErrorState) {
          _showErrorDialog(context, state.error);
        }

      },
      child: BlocBuilder<WebSettingCubit, WebSettingsState>(
        builder: (context, state) {

          /// initial API call
          if (state is WebSettingInitialState) {
            context.read<WebSettingCubit>().webSettings(context);
          }

          return Scaffold(
            appBar: MyAppBar(txt: 'Help & Support', centerTitle: true),
            body: Stack(
              children: [


                RefreshIndicator(
                  onRefresh: () async {
                    context.read<WebSettingCubit>().webSettings(context);
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        if (state is WebSettingLoadingState) ...[
                          Container(
                            margin: EdgeInsets.only(top: height * 0.015),
                            padding: EdgeInsets.symmetric(
                              horizontal: hrScreenPad(context),
                              vertical: height * 0.015,
                            ),
                            decoration: BoxDecoration(color: AppColor.white),
                            child: Column(
                              children: [
                                SupportShimmer(),
                                GapV(0.02),
                                SupportShimmer(),
                                GapV(0.02),
                                SupportShimmer(),
                                GapV(0.02),
                                SupportShimmer(),
                              ],
                            ),
                          ),
                        ],
                        if (state is WebSettingSuccessState) ...[
                          Container(
                            margin: EdgeInsets.only(top: height * 0.015),
                            padding: EdgeInsets.symmetric(
                              horizontal: hrScreenPad(context),
                              vertical: height * 0.015,
                            ),
                            decoration:
                             BoxDecoration(color: AppColor.white),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: (){
                                    context.read<HelperCubit>().openMail(email:  state.webSettingModel.data.emailId.toLowerCase());
                                  },
                                  child: _boxIcon(
                                      SvgImages.mail,
                                      state.webSettingModel.data.emailId.toLowerCase()),
                                ),
                                GapV(0.02),
                                InkWell(
                                  onTap: (){
                                    context.read<HelperCubit>().makePhoneCall('+91${state.webSettingModel.data.phoneNo}');
                                  },
                                  child: _boxIcon(
                                      SvgImages.phone,
                                      state.webSettingModel.data.phoneNo),
                                ),
                                GapV(0.02),
                                InkWell(
                                  onTap: ()async {
                                   await context.read<HelperCubit>().openWhatsApp(phoneNumber: '+91${state.webSettingModel.data.whatsappNo}');
                                  },
                                  child: _boxIcon(
                                      SvgImages.whatsapp,
                                      state.webSettingModel.data.whatsappNo),
                                ),
                                GapV(0.03),
                                const SixteenText(
                                    txt: 'Write Your Query Here'),
                                GapV(0.01),
                                MyField(
                                  controller: controller,
                                  hint: 'Write Your Query Here',
                                  brColor: AppColor.greyColor,
                                  filled: false,
                                  maxLines: 4,
                                ),
                              ],
                            ),
                          ),
                        ],


                      ],
                    ),
                  ),
                ),



              ],
            ),
            bottomNavigationBar: SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: height * 0.01,
                  left: hrScreenPad(context),
                  right: hrScreenPad(context),
                ),
                child: MyButton(name: 'Submit', click: () {}),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _boxIcon(String icon, String txt) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration:  BoxDecoration(
            shape: BoxShape.circle,
            color: AppColor.lightBlue,
          ),
          child: SvgPicture.asset(icon, height: 25),
        ),
        GapH(0.02),
        FourteenText(txt: txt,),
      ],
    );
  }





  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          title: const Text(
            'Error',
            style: TextStyle(
                color: Colors.red,
                fontSize: 16,
                fontWeight: FontWeight.w600),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.read<WebSettingCubit>().webSettings(context);
                },
                child: Text(
                  'Retry',
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColor.appBlueClr),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
