import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:zomocook_user/widgets/customText.dart';

import '../utils/app_color.dart';
import '../utils/helper.dart';

class UploadDocDialog extends StatefulWidget {
  const UploadDocDialog({super.key});

  @override
  State<UploadDocDialog> createState() => _UploadDocDialogState();
}

class _UploadDocDialogState extends State<UploadDocDialog> {
  File? selectedFile;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.5,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.7),
              blurRadius: 12,
              spreadRadius: 2,
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(
                    CupertinoIcons.info_circle_fill,
                    size: 18,
                    color: Colors.red,
                  ),
                  SizedBox(width: 5),
                  CustomText(
                    text: 'Select *pdf format file size upto 5MB only',
                    fontSize: 12,
                  ),
                ],
              ),
              SizedBox(height: 20),

              GestureDetector(
                onTap: () async {
                  final file = await Helper.pickPdfFile();
                  if (file != null) {
                    setState(() {
                      selectedFile = file;
                    });
                  }
                },
                child: DottedBorder(
                  options: RectDottedBorderOptions(
                    borderPadding: EdgeInsets.zero,
                    padding: const EdgeInsets.all(6),
                    strokeWidth: 1.5,
                    color: Colors.grey.shade300,
                    dashPattern: const [6, 4],
                    strokeCap: StrokeCap.round,
                  ),
                  child: Container(
                    height: 150,

                    alignment: Alignment.center,
                    child: Container(
                      decoration: BoxDecoration(
                        color: selectedFile == null
                            ? Colors.grey.shade200
                            : null,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15.0,
                          vertical: 6,
                        ),
                        child: selectedFile == null
                            ? Column(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Icon(CupertinoIcons.cloud_upload),
                                  SizedBox(height: 4),
                                  Text(
                                    'Upload document',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              )
                            : Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.picture_as_pdf,
                                          color: Colors.red,
                                          size: 26,
                                        ),
                                        const SizedBox(width: 6),

                                        /// 📄 FILE NAME (overflow handled)
                                        Expanded(
                                          child: Text(
                                            Helper.getFileName(selectedFile!),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    TextButton(
                                      onPressed: () {
                                        OpenFilex.open(selectedFile!.path);
                                      },
                                      style: TextButton.styleFrom(
                                        padding: const EdgeInsets.all(0),

                                        minimumSize: Size(0, 0),
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: Text(
                                        'Open',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.appBlueClr,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
              ),

              if (selectedFile != null) ...[
                const SizedBox(height: 16),
                SizedBox(
                  height: 40,
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.appBlueClr,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context, selectedFile);
                    },
                    child: const Text(
                      'Upload',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
