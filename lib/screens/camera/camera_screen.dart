import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraScreen extends StatefulWidget {
  final List<CameraDescription> cameras;

  const CameraScreen({super.key, required this.cameras});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController controller;
  late Future<void> initializeControllerFuture;

  int selectedCameraIndex = 0;
  File? capturedImage;

  @override
  void initState() {
    super.initState();
    _initCamera(selectedCameraIndex);
  }

  void _initCamera(int index) {
    controller = CameraController(
      widget.cameras[index],
      ResolutionPreset.max,
      enableAudio: false,
    );
    initializeControllerFuture = controller.initialize();
    setState(() {});
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _switchCamera() async {
    selectedCameraIndex = (selectedCameraIndex + 1) % widget.cameras.length;
    await controller.dispose();
    _initCamera(selectedCameraIndex);
  }

  Future<void> _takePicture() async {
    try {
      await initializeControllerFuture;
      final img = await controller.takePicture();
      setState(() {
        capturedImage = File(img.path);
      });
    } catch (e) {
      print("Error taking picture: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: capturedImage == null
          ? _buildCameraPreview()
          : _buildImagePreview(context),
    );
  }

  // ---------------- PREVIEW UI ----------------
  Widget _buildCameraPreview() {
    return Stack(
      children: [
        FutureBuilder(
          future: initializeControllerFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              return Positioned.fill(
                child: FittedBox(
                  fit: BoxFit.cover, // 🔥 पूरा screen cover करेगा
                  child: SizedBox(
                    width: controller.value.previewSize!.height,
                    height: controller.value.previewSize!.width,
                    child: CameraPreview(controller),
                  ),
                ),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),

        // Close Button
        Positioned(
          top: 40,
          left: 20,
          child: CircleAvatar(
            backgroundColor: Colors.black54,
            child: IconButton(
              icon: Icon(Icons.close, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),

        // Switch Camera Button
        Positioned(
          top: 40,
          right: 20,
          child: CircleAvatar(
            backgroundColor: Colors.black54,
            child: IconButton(
              icon: Icon(Icons.cameraswitch, color: Colors.white),
              onPressed: _switchCamera,
            ),
          ),
        ),

        // Capture Button
        Positioned(
          bottom: 60,
          left: 0,
          right: 0,
          child: Center(
            child: GestureDetector(
              onTap: _takePicture,
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 5),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------- CLICKED IMAGE PREVIEW ----------------
  Widget _buildImagePreview(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.file(
            capturedImage!,
            fit: BoxFit.cover, // 🔥 FULL SCREEN height cover
          ),
        ),

        // Close (Retake)
        Positioned(
          top: 40,
          left: 20,
          child: CircleAvatar(
            backgroundColor: Colors.black54,
            child: IconButton(
              icon: Icon(Icons.close, color: Colors.white),
              onPressed: () {
                setState(() => capturedImage = null);
              },
            ),
          ),
        ),

        // Tick (Accept)
        Positioned(
          bottom: 60,
          right: 40,
          child: CircleAvatar(
            radius: 30,
            backgroundColor: Colors.green,
            child: IconButton(
              icon: Icon(Icons.check, color: Colors.white),
              onPressed: () => Navigator.pop(context, capturedImage),
            ),
          ),
        ),
      ],
    );
  }
}
