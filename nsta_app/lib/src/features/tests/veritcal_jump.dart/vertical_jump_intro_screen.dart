import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sih/src/features/tests/camera_test_screen.dart';
import 'package:sih/src/features/tests/veritcal_jump.dart/demo_test.dart';
import 'package:sih/src/shared/widgets/buttons.dart';

class VerticalJumpIntroScreen extends StatefulWidget {
  const VerticalJumpIntroScreen({super.key});

  @override
  State<VerticalJumpIntroScreen> createState() => _VerticalJumpIntroScreenState();
}

class _VerticalJumpIntroScreenState extends State<VerticalJumpIntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Test')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            AspectRatio(
              aspectRatio: 16/9,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.sports_kabaddi, size: 100, color: Colors.orange),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Vertical Jump', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text(
              'Stand straight, jump as high as possible. Ensure camera captures full body.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),
            PrimaryButton(label: 'Start Test', onPressed: () {}),
            const SizedBox(height: 12),
            SecondaryButton(label: 'Watch Demo', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}


