import 'dart:async';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '../../core/api_service.dart';

class SchedulerPage extends StatefulWidget {
  const SchedulerPage({super.key});

  @override
  State<SchedulerPage> createState() => _SchedulerPageState();
}

class _SchedulerPageState extends State<SchedulerPage> {
  TimeOfDay? selectedTime;
  CameraController? controller;
  Timer? timer;
  bool isRunning = false;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future<void> initCamera() async {
    final cameras = await availableCameras();
    controller = CameraController(cameras[0], ResolutionPreset.medium);
    await controller!.initialize();
    setState(() {});
  }

  void scheduleCapture() {
    final now = DateTime.now();
    final scheduled = DateTime(
      now.year,
      now.month,
      now.day,
      selectedTime!.hour,
      selectedTime!.minute,
    );

    final difference = scheduled.difference(now);

    timer = Timer(difference, () async {
      await controller!.startVideoRecording();
      isRunning = true;
      setState(() {});

      await Future.delayed(const Duration(minutes: 5));

      final file = await controller!.stopVideoRecording();
      await ApiService.uploadFile(File(file.path));

      isRunning = false;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Auto Scheduler")),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () async {
              selectedTime = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );
            },
            child: const Text("Select Time"),
          ),
          ElevatedButton(
            onPressed: selectedTime == null ? null : scheduleCapture,
            child: const Text("Start Auto Capture"),
          ),
          if (isRunning) const Text("Recording..."),
        ],
      ),
    );
  }
}