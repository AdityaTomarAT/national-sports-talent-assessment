import 'package:flutter/material.dart';
import 'package:sih/src/shared/widgets/buttons.dart';
import 'package:sih/src/shared/widgets/custom_appbar.dart'; // Assuming you have this file

class SitUpsIntroScreen extends StatefulWidget {
  const SitUpsIntroScreen({super.key});

  @override
  State<SitUpsIntroScreen> createState() => _SitUpsIntroScreenState();
}

class _SitUpsIntroScreenState extends State<SitUpsIntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(title: 'Sit-Ups Test', icon: Icons.arrow_back_sharp),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.fitness_center, size: 100, color: Colors.green),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Sit-ups', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text(
              'Lie down with your knees bent and perform as many sit-ups as you can. Keep your full body in the frame.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),
            PrimaryButton(label: 'Start Test', onPressed: () => Navigator.of(context).pushNamed('/tests/camera')),
            const SizedBox(height: 12),
            SecondaryButton(label: 'Watch Demo', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}