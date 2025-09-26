import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';

class VideoPoseTestScreen extends StatefulWidget {
  const VideoPoseTestScreen({Key? key}) : super(key: key);

  @override
  State<VideoPoseTestScreen> createState() => _VideoPoseTestScreenState();
}

class _VideoPoseTestScreenState extends State<VideoPoseTestScreen> {
  CameraController? _cameraController;
  final PoseDetector _poseDetector =
  PoseDetector(options: PoseDetectorOptions(mode: PoseDetectionMode.single));
  bool _isRecording = false;
  String _result = 'Press start to record jump';
  double _userHeightCm = 175.0;
  XFile? _videoFile;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    final camera =
    cameras.firstWhere((cam) => cam.lensDirection == CameraLensDirection.back);

    _cameraController = CameraController(
      camera,
      ResolutionPreset.medium,
      enableAudio: true,
    );

    await _cameraController!.initialize();
    setState(() {});
  }

  Future<void> _startRecording() async {
    await _cameraController!.startVideoRecording();
    setState(() {
      _isRecording = true;
      _result = 'Recording...';
    });
  }

  Future<void> _stopRecordingAndProcess() async {
    final videoFile = await _cameraController!.stopVideoRecording();
    setState(() {
      _isRecording = false;
      _result = 'Processing video...';
    });

    final tempDir = await getTemporaryDirectory();
    final frameDir = Directory('${tempDir.path}/frames');
    if (!frameDir.existsSync()) frameDir.createSync();

    // Extract frames using FFmpeg (every 0.2s)
    await FFmpegKit.execute(
        '-i ${videoFile.path} -vf fps=5 ${frameDir.path}/frame_%03d.png');

    final files = frameDir.listSync().whereType<File>().toList();
    int maxHeight = 0;

    for (final file in files) {
      final inputImage = InputImage.fromFilePath(file.path);
      final poses = await _poseDetector.processImage(inputImage);
      if (poses.isNotEmpty) {
        final height = _calculateJumpHeight(poses.first, _userHeightCm);
        if (height > maxHeight) maxHeight = height.round();
      }
    }

    setState(() {
      _result = 'Video processed!\nMax Jump Height: $maxHeight cm';
    });
    print('✅ Max Jump Height: $maxHeight cm');
  }

  double _calculateJumpHeight(Pose pose, double userHeightCm) {
    final leftHip = pose.landmarks[PoseLandmarkType.leftHip];
    final rightHip = pose.landmarks[PoseLandmarkType.rightHip];
    final leftHeel = pose.landmarks[PoseLandmarkType.leftHeel];
    final rightHeel = pose.landmarks[PoseLandmarkType.rightHeel];
    final leftEye = pose.landmarks[PoseLandmarkType.leftEye];
    final rightEye = pose.landmarks[PoseLandmarkType.rightEye];

    if (leftHip == null ||
        rightHip == null ||
        leftHeel == null ||
        rightHeel == null ||
        leftEye == null ||
        rightEye == null) return 0.0;

    final hipY = (leftHip.y + rightHip.y) / 2;
    final heelY = (leftHeel.y + rightHeel.y) / 2;
    final headY = (leftEye.y + rightEye.y) / 2;

    final personHeightPx = heelY - headY;
    if (personHeightPx <= 0) return 0.0;

    final jumpHeightPx = heelY - hipY;
    return jumpHeightPx * userHeightCm / personHeightPx;
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _poseDetector.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Record Jump')),
      body: Stack(
        children: [
          CameraPreview(_cameraController!),
          Positioned(
            bottom: 50,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Text(
                  _result,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: _isRecording ? null : _startRecording,
                      child: const Text('Start Recording'),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: _isRecording ? _stopRecordingAndProcess : null,
                      child: const Text('Stop & Process'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
