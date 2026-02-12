import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:zomocook_user/bloc/load_document/load_document_cubit.dart';
import 'package:zomocook_user/bloc/load_document/load_document_states.dart';
import 'package:zomocook_user/utils/space.dart';

import '../../../bloc/file_upload/file_upload_cubit.dart';
import '../../../bloc/file_upload/file_upload_states.dart';
import '../../../bloc/upload_document/upload_doc_cubit.dart';
import '../../../bloc/upload_document/upload_doc_state.dart';
import '../../../components/all_txt.dart';
import '../../../components/reusable_dropdown.dart';
import '../../../utils/app_color.dart';
import '../../../widgets/file_widget.dart';

class DocumentUpload extends StatefulWidget {
  const DocumentUpload({super.key});

  @override
  State<DocumentUpload> createState() => _DocumentUploadState();
}

class _DocumentUploadState extends State<DocumentUpload> {
  late List<FileUploadCubit> fileCubits;

  @override
  void initState() {
    super.initState();
    context.read<LoadDocumentCubit>().loadDocument(
      context: context,
      tab: 'documents',
    );
    fileCubits = List.generate(6, (_) => FileUploadCubit());
  }

  final List<DropdownItem> items = [
    DropdownItem(id: 1, name: "Aadhaar Card"),
    DropdownItem(id: 2, name: "Pan Card"),
    DropdownItem(id: 3, name: "Voter ID"),
  ];

  TextEditingController controller = TextEditingController();
  @override
  void dispose() {
    for (var c in fileCubits) {
      c.close();
    }
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: BlocConsumer<UploadDocCubit, UploadDocState>(
          listener: (context, state) {
            if (state is UploadDocSuccessState) {
              Fluttertoast.showToast(
                msg: state.responseModel.message.toString(),
              );
            }

            if (state is UploadDocErrorState) {
              Fluttertoast.showToast(msg: state.error);
            }
          },
          builder: (context, state) {
            final bool isLoading = state is UploadDocLoadingState;
            return InkWell(
              onTap: () {
                if (controller.text.isEmpty) {
                  Fluttertoast.showToast(msg: "Please select ID proof type");
                  return;
                }

                // Check: either file picked OR fileUrl exists
                if (fileCubits[0].pickedFile == null &&
                    (fileCubits[0].fileUrl == null || fileCubits[0].fileUrl!.isEmpty)) {
                  Fluttertoast.showToast(msg: "Please upload ID Proof");
                  return;
                }

                if (fileCubits[1].pickedFile == null &&
                    (fileCubits[1].fileUrl == null || fileCubits[1].fileUrl!.isEmpty)) {
                  Fluttertoast.showToast(msg: "Please upload Address Proof");
                  return;
                }

                if (fileCubits[2].pickedFile == null &&
                    (fileCubits[2].fileUrl == null || fileCubits[2].fileUrl!.isEmpty)) {
                  Fluttertoast.showToast(
                    msg: "Please upload Police verification",
                  );
                  return;
                }

                if (fileCubits[3].pickedFile == null &&
                    (fileCubits[3].fileUrl == null || fileCubits[3].fileUrl!.isEmpty)) {
                  Fluttertoast.showToast(msg: "Please upload resume");
                  return;
                }

                if (fileCubits[4].pickedFile == null &&
                    (fileCubits[4].fileUrl == null || fileCubits[4].fileUrl!.isEmpty)) {
                  Fluttertoast.showToast(
                    msg: "Please upload academic certificate",
                  );
                  return;
                }

                if (fileCubits[5].pickedFile == null &&
                    (fileCubits[5].fileUrl == null || fileCubits[5].fileUrl!.isEmpty)) {
                  Fluttertoast.showToast(
                    msg: "Please upload experience certificate",
                  );
                  return;
                }

                context.read<UploadDocCubit>().uploadDocuments(
                  context: context,
                  idProofType: controller.text,
                  tab: 'documents',
                  idProof: fileCubits[0].pickedFile,
                  addressProof: fileCubits[1].pickedFile,
                  policeVerification: fileCubits[2].pickedFile,
                  resume: fileCubits[3].pickedFile,
                  academicCertificate: fileCubits[4].pickedFile,
                  experienceCertificate: fileCubits[5].pickedFile,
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
                            strokeWidth: 2,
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
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: BlocConsumer<LoadDocumentCubit, LoadDocumentStates>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ReusableDropdown(
                  items: items,
                  controller: controller,
                  size: size,
                  title: 'Id Proof Type',
                  hint: 'Select proof type',
                  disabledIds: [],
                ),
                GapV(0.02),
                Column(
                  children: List.generate(6, (index) {
                    return BlocProvider.value(
                      value: fileCubits[index],
                      child: BlocBuilder<FileUploadCubit, FileUploadState>(
                        builder: (context, state) {
                          return FileWidget(
                            size: size,
                            state: state,
                            onTap: () => fileCubits[index].pickFile(),
                            onView: () => fileCubits[index].openFile(),
                            title: index == 0
                                ? 'ID Proof'
                                : index == 1
                                ? 'Address Proof'
                                : index == 2
                                ? 'Police Verification'
                                : index == 3
                                ? 'Resume'
                                : index == 4
                                ? 'Academic Certificate'
                                : 'Experience Certificate',
                          );
                        },
                      ),
                    );
                  }),
                ),
              ],
            );
          },
          listener: (BuildContext context, LoadDocumentStates state) {
            if (state is LoadDocumentSuccess) {
              final d = state.loadDocumentModel.data;

              controller.text = d?.idProofType ?? "";

              fileCubits[0].setFromUrl(d?.idProof ?? "");
              fileCubits[1].setFromUrl(d?.addressProof ?? "");
              fileCubits[2].setFromUrl(d?.policeVerification ?? "");
              fileCubits[3].setFromUrl(d?.resume ?? "");
              fileCubits[4].setFromUrl(d?.academicCertificate ?? "");
              fileCubits[5].setFromUrl(d?.experienceCertificate ?? "");
            }
            if (state is LoadDocumentError) {
              Fluttertoast.showToast(msg: state.err);
            }
          },
        ),
      ),
    );
  }
}

class DropdownItem {
  final int id;
  final String name;

  DropdownItem({required this.id, required this.name});
}
