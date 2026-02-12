import 'package:flutter/material.dart';
import 'package:zomocook_user/utils/space.dart';

import '../bloc/file_upload/file_upload_states.dart';
import '../components/all_txt.dart';
import '../utils/app_color.dart';

import 'package:flutter/material.dart';
import '../utils/app_color.dart';
import '../components/all_txt.dart';


class FileWidget extends StatelessWidget {
  const FileWidget({
    super.key,
    required this.size,
    required this.state,
    this.onTap,
    this.onView, required this.title,
  });

  final Size size;
  final FileUploadState state;
  final VoidCallback? onTap;
  final VoidCallback? onView;
  final String title;

  @override
  Widget build(BuildContext context) {
    String txt = "No file chosen";
    bool isLoading = false;
    bool showView = false;

    if (state is FileUploadLoading) {
      txt = "Uploading...";
      isLoading = true;
    } else if (state is FileUploadSuccess) {
      txt = (state as FileUploadSuccess).fileName;
      showView = true;
    } else if (state is FileUploadError) {
      txt = (state as FileUploadError).message;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TwelveText(txt: title,weight: FontWeight.w600,),
        GapV(0.01),
        Row(
          children: [
            /// Choose File
            Expanded(
              flex: 2,
              child: InkWell(
                onTap: isLoading ? null : onTap,
                splashColor: AppColor.appRedClr.withOpacity(0.5),
                child: Container(
                  height: size.height * 0.06,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(5),
                      bottomLeft: Radius.circular(5),
                    ),
                    border: Border(bottom: BorderSide(color: AppColor.appRedClr)),
                    color: Colors.grey.shade200,
                  ),
                  child: Center(
                    child: isLoading
                        ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                        : const TwelveText(
                      txt: 'Choose File',
                      weight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            /// File Name / Status Text
            Expanded(
              flex: 4,
              child: Container(
                height: size.height * 0.06,
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: AppColor.appRedClr)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                child: FourteenText(
                  txt: state is FileUploadError ?'No file chosen':txt,
                  clr: state is FileUploadError ? Colors.grey :showView?Colors.black: Colors.grey,
                  line: 1,
                  flow: TextOverflow.ellipsis,
                ),
              ),
            ),

            /// View Button
            Expanded(
              flex: 1,
              child: InkWell(
                onTap: showView ? onView : null,
                splashColor: AppColor.appRedClr.withOpacity(0.5),
                child: Container(
                  height: size.height * 0.06,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(5),
                      bottomRight: Radius.circular(5),
                    ),
                    color: showView
                        ? AppColor.appRedClr
                        : AppColor.appRedClr.withOpacity(0.4),
                  ),
                  child:  Center(
                    child: Icon(
                      Icons.visibility,
                      color: AppColor.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        GapV(0.02),
      ],
    );
  }
}