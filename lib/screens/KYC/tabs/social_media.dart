import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/screens/KYC/tabs/document_upload.dart';

import '../../../bloc/social_media/social_media_cubit.dart';
import '../../../bloc/social_media/social_media_state.dart';
import '../../../components/all_txt.dart';
import '../../../components/border_line_fields.dart';
import '../../../components/reusable_dropdown.dart';
import '../../../utils/app_color.dart';
import '../../../utils/space.dart';

class SocialMedia extends StatefulWidget {
  const SocialMedia({super.key});

  @override
  State<SocialMedia> createState() => _SocialMediaState();
}

class _SocialMediaState extends State<SocialMedia> {
  final List<DropdownItem> items = [
    DropdownItem(id: 1, name: "Facebook"),
    DropdownItem(id: 2, name: "Instagram"),
    DropdownItem(id: 3, name: "Twitter"),
    DropdownItem(id: 4, name: "Linkedin"),
    DropdownItem(id: 5, name: "Youtube"),
  ];

  @override
  void initState() {
    super.initState();
    context.read<SocialMediaUploadCubit>().getSocialUrl(
      context: context,
      tab: 'social',
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: BlocConsumer<SocialMediaUploadCubit, SocialMediaStates>(
          builder: (context, state) {
            final bool isLoading = state is SocialMediaLoading ;


            return InkWell(
              onTap: isLoading
                  ? null
                  : () {
                final socialMediaState =
                    context.read<SocialMediaCubit>().state;
                final list = socialMediaState.list;

                // Validation
                bool hasError = false;

                for (int i = 0; i < list.length; i++) {
                  final item = list[i];

                  // Check if platform is selected
                  if (item.ddController.text.isEmpty) {
                    Fluttertoast.showToast(
                      msg:
                      "Please select social platform at position ${i + 1}",
                    );
                    hasError = true;
                    break;
                  }

                  // Check if URL is entered
                  if (item.url.text.trim().isEmpty) {
                    Fluttertoast.showToast(
                      msg:
                      "Please enter URL for ${item.ddController.text}",
                    );
                    hasError = true;
                    break;
                  }

                  // Basic URL validation
                  if (!item.url.text.trim().startsWith('http://') &&
                      !item.url.text.trim().startsWith('https://')) {
                    Fluttertoast.showToast(
                      msg:
                      "Please enter valid URL for ${item.ddController.text}",
                    );
                    hasError = true;
                    break;
                  }
                }

                if (hasError) return;

                // Prepare data for API
                List<String> socialTypes = [];
                List<String> socialUrls = [];

                for (var item in list) {
                  socialTypes.add(item.ddController.text);
                  socialUrls.add(item.url.text.trim());
                }
                context.read<SocialMediaUploadCubit>().saveSocialCubit(
                  context: context,
                  tab: 'social',
                  social_type: socialTypes,
                  social_url: socialUrls,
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
                      strokeWidth: 3,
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
          },
          listener: (BuildContext context, SocialMediaStates state) {
            // Handle Load Success - Prefill Data
            if (state is LoadSocialSuccess) {
              final socialMediaItems =
                  state.loadSocialModel.data?.socialMedia ?? [];

              if (socialMediaItems.isNotEmpty) {
                // Prefill the data
                context.read<SocialMediaCubit>().prefillData(socialMediaItems);
              }
            }

            // Handle Load Error
            if (state is LoadSocialError) {
              debugPrint('Load Error: ${state.err}');
              // Don't show toast for load error, user can still add manually
            }

            // Handle Save Success
            if (state is SocialMediaSuccess) {
              Fluttertoast.showToast(
                msg: state.commonResponseModel.message ??
                    "Social media saved successfully",
              );

              // Reload data after successful save
              context.read<SocialMediaUploadCubit>().getSocialUrl(
                context: context,
                tab: 'social',
              );
            }

            // Handle Save Error
            if (state is SocialMediaError) {
              Fluttertoast.showToast(msg: state.err);
            }
          },
        ),
      ),
      body: BlocBuilder<SocialMediaCubit, SocialMediaState>(
        builder: (context, state) {
          if(state is LoadSocialLoading){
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
          final cubit = context.read<SocialMediaCubit>();
          return SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: List.generate(state.list.length, (index) {
                final item = state.list[index];
                final disabledIds = cubit.getDisabledIdsForIndex(index);
                return Stack(
                  children: [
                    Container(
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            ReusableDropdown(
                              items: items,
                              controller: item.ddController,
                              size: size,
                              title: 'Social Platform',
                              hint: 'Select option',
                              disabledIds: disabledIds,
                            ),
                            GapV(0.02),
                            BorderTextFields(
                              size: size,
                              fieldTitle: 'URL',
                              hint: 'Enter platform url',
                              controller: item.url,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (index == 0)
                      Positioned(
                        right: 8,
                        top: 5,
                        child: InkWell(
                          splashColor: AppColor.appRedClr.withOpacity(0.5),
                          radius: 15,
                          onTap: () {
                            if (state.list.length >= 5) {
                              Fluttertoast.showToast(
                                msg: "Maximum 5 platforms allowed",
                              );
                              return;
                            }
                            cubit.addSection();
                          },
                          child: Icon(
                            Icons.add_circle,
                            color: AppColor.appRedClr,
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
                            cubit.removeSection(index);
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
            ),
          );
        },
      ),
    );
  }
}