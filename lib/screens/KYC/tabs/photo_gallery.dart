import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/widgets/confirm_dialog.dart';

import '../../../bloc/multi_image/multi_image_cubit.dart';
import '../../../bloc/multi_image/multi_image_state.dart';
import '../../../bloc/photo_gallery/photo_gallery_cubit.dart';
import '../../../bloc/photo_gallery/photo_gallery_states.dart';
import '../../../components/all_txt.dart';
import '../../../utils/app_color.dart';
import '../../../utils/app_images.dart';
import '../../../utils/space.dart';
import '../../../utils/utils.dart';
import '../../../widgets/loader_widget.dart';

class PhotoGallery extends StatefulWidget {
  const PhotoGallery({super.key});

  @override
  State<PhotoGallery> createState() => _PhotoGalleryState();
}

class _PhotoGalleryState extends State<PhotoGallery> {
  // ✅ Add these listener methods
  @override
  void initState() {
    super.initState();

    debugPrint('🟢 PhotoGallery initState');

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadGallery();
    });
  }

  void _loadGallery() {
    debugPrint('📸 Loading Gallery...');
    context.read<LoadGalleryCubit>().fetchGallery(
      context: context,
      tab: 'gallery',
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              // ================= SUBMIT BUTTON =================
              Expanded(
                child: BlocConsumer<PhotoGalleryUploadCubit, PhotoGalleryUploadState>(
                  listener: (context, uploadState) {
                    debugPrint(
                      '🎧🎧🎧 LISTENER TRIGGERED - State: ${uploadState.runtimeType} 🎧🎧🎧',
                    );

                    if (uploadState is PhotoGalleryUploadSuccess) {
                      debugPrint('✅✅✅ UPLOAD SUCCESS IN LISTENER ✅✅✅');

                      Fluttertoast.showToast(
                        msg: 'Images uploaded successfully',
                        toastLength: Toast.LENGTH_SHORT,
                      );

                      debugPrint('🧹 About to call clearAll...');

                      // ✅ Try immediate call
                      final cubit = context.read<MultiImageCubit>();
                      debugPrint(
                        '🧹 Cubit images before clear: ${cubit.images.length}',
                      );
                      cubit.clearAll();
                      debugPrint(
                        '🧹 Cubit images after clear: ${cubit.images.length}',
                      );

                      // ✅ Reload gallery
                      debugPrint('📸 About to reload gallery...');
                      _loadGallery();
                    }

                    if (uploadState is PhotoGalleryUploadError) {
                      Fluttertoast.showToast(msg: uploadState.error);
                    }

                    if (uploadState is PhotoGalleryUploadLoading) {}
                  },
                  builder: (context, uploadState) {
                    final bool isLoading =
                        uploadState is PhotoGalleryUploadLoading;

                    return InkWell(
                      onTap: isLoading
                          ? null
                          : () {
                              final images = context
                                  .read<MultiImageCubit>()
                                  .images;

                              if (images.isEmpty) {
                                Fluttertoast.showToast(
                                  msg: 'Please select at least one image',
                                );
                                return;
                              }

                              debugPrint('🚀 Calling uploadPhotos...');
                              context
                                  .read<PhotoGalleryUploadCubit>()
                                  .uploadPhotos(
                                    context: context,
                                    tab: 'gallery',
                                    images: images,
                                  );
                            },
                      child: Container(
                        width: size.width,
                        height: size.height * 0.065,
                        decoration: BoxDecoration(
                          color: isLoading
                              ? AppColor.appRedClr.withOpacity(0.6)
                              : AppColor.appRedClr,
                          borderRadius: BorderRadius.circular(5),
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
                                  txt: 'Submit',
                                  clr: AppColor.white,
                                  weight: FontWeight.w600,
                                ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(width: 10),

              // ================= ADD MORE BUTTON =================
              Expanded(
                child: InkWell(
                  onTap: () {
                    context.read<MultiImageCubit>().pickImages();
                  },
                  child: Container(
                    width: size.width,
                    height: size.height * 0.065,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: AppColor.appBlueClr, width: 2),
                    ),
                    child: Center(
                      child: SixteenText(
                        txt: 'Add More',
                        clr: AppColor.appBlueClr,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // ================= BODY =================
      body: BlocBuilder<MultiImageCubit, MultiImageState>(
        buildWhen: (previous, current) {
          debugPrint(
            '🏗️ MultiImage buildWhen: ${previous.runtimeType} → ${current.runtimeType}',
          );
          return true; // Always rebuild
        },
        builder: (context, multiState) {
          debugPrint(
            '🔄 MultiImage Builder - State: ${multiState.runtimeType}',
          );

          final pickedImages = multiState is MultiImageUpdated
              ? multiState.images
              : <File>[];

          debugPrint('📊 Picked Images Count: ${pickedImages.length}');

          // ✅ Show server gallery when no picked images
          if (pickedImages.isEmpty) {
            debugPrint('🖼️ Showing Server Gallery');
            return _buildServerGallery();
          }

          // ✅ Show local picked images
          debugPrint('📱 Showing Local Gallery');
          return _buildLocalGallery(pickedImages);
        },
      ),
    );
  }

  // ================= SERVER GALLERY =================
  Widget _buildServerGallery() {
    return BlocConsumer<LoadGalleryCubit, LoadGalleryState>(
      listenWhen: (previous, current) {
        debugPrint(
          '🎧 Gallery listenWhen: ${previous.runtimeType} → ${current.runtimeType}',
        );
        return true;
      },
      listener: (context, galleryState) {
        debugPrint('🎧 Gallery Listener - State: ${galleryState.runtimeType}');

        if (galleryState is LoadGalleryError) {
          Fluttertoast.showToast(msg: galleryState.error);
        }

        if (galleryState is DeleteImgSuccess) {
          Fluttertoast.showToast(msg: 'Image deleted successfully').then((
            value,
          ) {
            _loadGallery();
          });
        }

        if (galleryState is DeleteImgError) {
          debugPrint('❌ Delete Error: ${galleryState.error}');
          Fluttertoast.showToast(msg: galleryState.error);
        }
      },
      buildWhen: (previous, current) {
        debugPrint(
          '🏗️ Gallery buildWhen: ${previous.runtimeType} → ${current.runtimeType}',
        );
        return true;
      },
      builder: (context, galleryState) {
        debugPrint('🖼️ Gallery Builder - State: ${galleryState.runtimeType}');

        // ✅ Loading State
        if (galleryState is LoadGalleryLoading) {
          return _buildSkeletonGrid();
        }

        // ✅ Success State
        if (galleryState is LoadGallerySuccess) {
          final data = galleryState.responseModel.data?.candidateGallery ?? [];
          debugPrint('📸 Server Images: ${data.length}');

          if (data.isEmpty) {
            return _emptyWidget(context);
          }

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
            ),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final image = data[index].image ?? '';
              final imageId = data[index].id;

              return _serverImageTile(context, image, imageId, galleryState);
            },
          );
        }

        // ✅ Default
        return const SizedBox.shrink();
      },
    );
  }

  // ================= LOCAL GALLERY =================
  Widget _buildLocalGallery(List<File> pickedImages) {
    return Column(
      children: [
        Expanded(
          child: BlocListener<MultiImageCubit, MultiImageState>(
            listener: (context, state) {
              debugPrint(
                '🎧 MultiImage Listener - State: ${state.runtimeType}',
              );

              if (state is MultiImageError) {
                Fluttertoast.showToast(msg: state.err);
              }
            },
            child: BlocBuilder<MultiImageCubit, MultiImageState>(
              builder: (context, state) {
                if (state is MultiImageLoading) {
                  return const UploadLoadingOverlay();
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5,
                  ),
                  itemCount: pickedImages.length,
                  itemBuilder: (context, index) {
                    return _localImageTile(context, pickedImages[index], index);
                  },
                );
              },
            ),
          ),
        ),
        GapV(0.02),
      ],
    );
  }

  // ================= SKELETON GRID =================
  Widget _buildSkeletonGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: 15,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
      itemBuilder: (_, __) => Skeletonizer(
        enabled: true,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
      ),
    );
  }
}

// ================= SERVER IMAGE TILE =================
Widget _serverImageTile(
  BuildContext context,
  String url,
  int id,
  LoadGalleryState galleryState,
) {
  final isDeleting =
      galleryState is DeleteImgLoading && galleryState.imageId == id.toString();

  if (isDeleting) {
    debugPrint('🔴 Image $id is deleting...');
  }

  return Stack(
    children: [
      Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: GestureDetector(
            onTap: () {
              openImageInBrowser(url);
            },
            child: CachedNetworkImage(
              imageUrl: url,
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image, color: Colors.grey),
              placeholder: (context, url) => Skeletonizer(
                enabled: true,
                enableSwitchAnimation: true,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
      ),

      if (!isDeleting)
        Positioned(
          top: 5,
          right: 3,
          child: GestureDetector(
            onTap: () {
              debugPrint('🗑️ Delete Clicked - ID: $id');
              showDialog(
                context: context,
                builder: (ctx) {
                  return AppConfirmDialog(
                    topWidget: Stack(
                      clipBehavior: Clip.none, // VERY IMPORTANT
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.red.withOpacity(0.1),
                          ),
                          child:  Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15.0,vertical: 10),
                            child: Icon(
                              CupertinoIcons.photo,
                              size: 50,
                              color: AppColor.appRedClr,
                            ),
                          ),
                        ),

                        // 🔴 Delete icon half outside
                        Positioned(
                          top: -10,
                          right: -10,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            child: const Icon(
                              CupertinoIcons.delete,
                              size: 18,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),

                    message: 'Are you sure to delete this image?',
                    actionButton:   BlocBuilder<
                        LoadGalleryCubit,
                        LoadGalleryState
                    >(

                      builder: (context, state) {
                        final bool
                        isLoading =
                        state
                        is DeleteImgLoading;

                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            AppColor
                                .appRedClr,
                          ),
                          onPressed: () {


                            // Delete image API call
                            context.read<LoadGalleryCubit>().delImg(
                              context: context,
                              imageId: id.toString(),
                            );

                            Navigator.of(
                              ctx,
                            ).pop();
                          },
                          child:
                          isLoading
                              ? SizedBox(
                            height:
                            20,
                            width:
                            20,
                            child: CircularProgressIndicator(
                              color:
                              AppColor.white,
                              strokeWidth:
                              2,
                            ),
                          )
                              : FourteenText(
                            txt:
                            "Remove",
                            weight:
                            FontWeight.w600,
                            clr: AppColor
                                .white,
                          ),
                        );
                      },
                    ),
                  );
                },
              );

            },
            child: const CircleAvatar(
              radius: 12,
              backgroundColor: Colors.black54,
              child: Icon(Icons.close, size: 16, color: Colors.white),
            ),
          ),
        ),

      if (isDeleting)
        Container(
          decoration: BoxDecoration(
            color: Colors.black45,
            borderRadius: BorderRadius.circular(5),
          ),
          child: const Center(
            child: SizedBox(
              height: 30,
              width: 30,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            ),
          ),
        ),
    ],
  );
}

// ================= LOCAL IMAGE TILE =================
Widget _localImageTile(BuildContext context, File file, int index) {
  return Stack(
    children: [
      Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => LocalImageViewer(file: file)),
              );
            },
            child: Image.file(
              file,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
      ),
      Positioned(
        top: 5,
        right: 3,
        child: GestureDetector(
          onTap: () {
            debugPrint('🗑️ Remove Local Image - Index: $index');
            context.read<MultiImageCubit>().removeImage(index);
          },
          child: const CircleAvatar(
            radius: 12,
            backgroundColor: Colors.black54,
            child: Icon(Icons.close, size: 16, color: Colors.white),
          ),
        ),
      ),
    ],
  );
}

// ================= EMPTY WIDGET =================
Widget _emptyWidget(BuildContext context) {
  final size = MediaQuery.of(context).size;

  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(AppImages.noImage, height: size.height * 0.3),
        GapV(0.01),
        FourteenText(txt: 'No Images Found', weight: FontWeight.w600),
        GapV(0.01),
        TwelveText(
          txt: 'Please choose Images from Gallery',
          weight: FontWeight.w400,
        ),
        GapV(0.01),
        ElevatedButton(
          onPressed: () {
            debugPrint('📤 Upload Button Clicked from Empty State');
            context.read<MultiImageCubit>().pickImages();
          },
          child: const Text("Upload"),
        ),
      ],
    ),
  );
}

class LocalImageViewer extends StatelessWidget {
  final File file;

  const LocalImageViewer({super.key, required this.file});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: InteractiveViewer(
              minScale: 0.5,
              maxScale: 4,
              child: Image.file(file),
            ),
          ),
          Positioned(
            top: 40,
            left: 10,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
