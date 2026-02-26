import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '../../core/api_service.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? controller;
  List<CameraDescription>? cameras;
  bool isRecording = false;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future<void> initCamera() async {
    cameras = await availableCameras();
    controller = CameraController(cameras![0], ResolutionPreset.high);
    await controller!.initialize();
    setState(() {});
  }

  Future<void> captureImage() async {
    final file = await controller!.takePicture();
    await ApiService.uploadFile(File(file.path));
  }

  Future<void> recordVideo() async {
    if (!isRecording) {
      await controller!.startVideoRecording();
      setState(() => isRecording = true);
    } else {
      final file = await controller!.stopVideoRecording();
      setState(() => isRecording = false);
      await ApiService.uploadFile(File(file.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (controller == null || !controller!.value.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Manual Camera")),
      body: Column(
        children: [
          AspectRatio(
            aspectRatio: controller!.value.aspectRatio,
            child: CameraPreview(controller!),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: captureImage,
            child: const Text("Capture Image"),
          ),
          ElevatedButton(
            onPressed: recordVideo,
            child: Text(isRecording ? "Stop Recording" : "Record Video"),
          ),
        ],
      ),
    );
  }
}