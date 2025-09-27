import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sih/src/features/tests/endurance/endurance.dart';
import 'package:sih/src/features/tests/height/heigh_test.dart';
import 'package:sih/src/features/tests/shuttle_run/shuttle_run.dart';
import 'package:sih/src/features/tests/sit-ups/sit-ups.dart';
import 'package:sih/src/features/tests/veritcal_jump.dart/vertical_jump_intro_screen.dart';
import 'package:sih/src/shared/widgets/card.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GetStorage storage = GetStorage();
  File? imageFile;
  String userName = "User"; // default

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  void loadImageFromStorage() {
    final savedPath = storage.read<String>('profile_image');
    if (savedPath != null && File(savedPath).existsSync()) {
      setState(() => imageFile = File(savedPath));
    }
  }

  Future<void> fetchUserName() async {
    try {
      final uid = _auth.currentUser?.uid;
      if (uid != null) {
        final doc = await _db.collection('users').doc(uid).get();
        if (doc.exists) {
          final data = doc.data();
          setState(() {
            userName = data?['name'] ?? "User";
          });
        }
      }
    } catch (e) {
      print("Error fetching user name: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    loadImageFromStorage();
    fetchUserName();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        actions: [Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Theme.of(context).primaryColor,
            backgroundImage: imageFile != null ? FileImage(imageFile!) : null,
            child: imageFile == null
                ? ClipOval(
                    child: Image.asset(
                      'assets/images/user.png',
                      fit: BoxFit.cover,
                      width: 45,
                      height: 45,
                    ),
                  )
                : null,
          ),
        ),],
        title: Text(
          'Hi.. $userName 👋',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(child: buildCard('Vertical Jump', Icons.sports_handball, onTap: (){
                  Get.to(VerticalJumpIntroScreen());
                })),
                const SizedBox(width: 12),
                Expanded(child: buildCard('Shuttle Run', Icons.directions_run, onTap: (){
                  Get.to(ShuttleRunIntroScreen());
                })),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: buildCard('Sit-ups', Icons.fitness_center, onTap: (){
                  Get.to(SitUpsIntroScreen());
                })),
                const SizedBox(width: 12),
                Expanded(
                    child:
                        buildCard('Endurance Run', Icons.directions_run_outlined, onTap: (){
                  Get.to(EnduranceRunIntroScreen());
                })),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: buildCard('Height/Weight', Icons.straighten, onTap: (){
                  Get.to(HeightWeightIntroScreen());
                })),
                const SizedBox(width: 12),
                Expanded(child: buildCard('More Tests', Icons.more_horiz)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
