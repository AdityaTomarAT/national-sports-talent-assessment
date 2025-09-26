import 'package:flutter/material.dart';
import 'package:sih/src/shared/widgets/buttons.dart';
import 'package:sih/src/shared/widgets/custom_appbar.dart'; // Assuming you have this file

class EnduranceRunIntroScreen extends StatefulWidget {
  const EnduranceRunIntroScreen({super.key});

  @override
  State<EnduranceRunIntroScreen> createState() =>
      _EnduranceRunIntroScreenState();
}

class _EnduranceRunIntroScreenState extends State<EnduranceRunIntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
          title: 'Endurance Test', icon: Icons.arrow_back_outlined),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.directions_run_outlined,
                    size: 100, color: Colors.red),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Endurance Run',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text(
              'Run a set distance or for a specified duration to test your cardiovascular fitness. Keep the runner in frame.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
                label: 'Start Test',
                onPressed: () =>
                    Navigator.of(context).pushNamed('/tests/camera')),
            const SizedBox(height: 12),
            SecondaryButton(label: 'Watch Demo', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
