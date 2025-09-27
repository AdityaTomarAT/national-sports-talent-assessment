import 'package:flutter/material.dart';
import 'package:sih/src/shared/widgets/buttons.dart';
import 'package:sih/src/shared/widgets/custom_appbar.dart'; // Assuming you have this file

class HeightWeightIntroScreen extends StatefulWidget {
  const HeightWeightIntroScreen({super.key});

  @override
  State<HeightWeightIntroScreen> createState() => _HeightWeightIntroScreenState();
}

class _HeightWeightIntroScreenState extends State<HeightWeightIntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(title: 'Height & Weight', icon: Icons.arrow_back_sharp),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.purple.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.straighten, size: 100, color: Colors.purple),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Height / Weight', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text(
              'Enter your height and weight accurately. This information is crucial for your athletic profile.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),
            // TODO: This button should navigate to a data entry form, not the camera.
            PrimaryButton(label: 'Enter Data', onPressed: () {
              // Navigator.of(context).pushNamed('/tests/data-entry-form');
            }),
            const SizedBox(height: 12),
            SecondaryButton(label: 'How to Measure', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}