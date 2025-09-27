import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:sih/src/core/services/firesotre_service.dart';
import 'package:sih/src/features/profile/profile_setup_screen.dart';
import 'package:sih/src/shared/widgets/buttons.dart';
import 'package:sih/src/shared/widgets/custom_appbar.dart';

class CreateProfileScreen extends StatefulWidget {
  // static const String route = '/create-profile';
  const CreateProfileScreen({super.key});

  @override
  State<CreateProfileScreen> createState() => _CreateProfileScreenState();
}

class _CreateProfileScreenState extends State<CreateProfileScreen> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _age = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  String? _gender;
  bool _isFetchingLocation = false;
  final _firestoreService = FirestoreService(); 

  @override
  void initState() {
    super.initState();
    _fetchUserCity();
  }

  Future<void> _fetchUserCity() async {
    setState(() => _isFetchingLocation = true);

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      setState(() {
        _locationController.text = "Permission Denied";
        _isFetchingLocation = false;
      });
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        final city = placemarks.first.locality ??
            placemarks.first.administrativeArea ??
            placemarks.first.country ??
            'Unknown';
        // setState(() => _locationController.text = city);
        setState(() {
          print(_locationController.text);
          _locationController.text = city;
          _isFetchingLocation = false;
        });
      } else {
        setState(() => _locationController.text = 'Unknown');
      }
    } catch (_) {
      setState(() => _locationController.text = 'Error fetching location');
    } finally {
      setState(() => _isFetchingLocation = false);
    }
  }

   Future<void> _saveProfile() async {
    if (_name.text.isEmpty || _age.text.isEmpty || _gender == null) {
      Get.snackbar('Error', 'Please fill all required fields',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    await FirestoreService.updateAthleteProfile(
      name: _name.text.trim(),
      age: _age.text.trim(),
      gender: _gender!,
      location: _locationController.text.trim(),
      onError: (message) {
         Get.snackbar('Failed Due to', message,
        snackPosition: SnackPosition.BOTTOM);
      },
      onSuccess: () {
         Get.snackbar('Success', 'Profile updated successfully',
        snackPosition: SnackPosition.BOTTOM);

    Get.to(() => const ProfileSetupScreen());
      },
    );

   
  }

  @override
  void dispose() {
    _name.dispose();
    _age.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Create Athelete Profile'),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            

            // Full Name
            Text('Full Name', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold) ),
            TextField(
              controller: _name,
              decoration: const InputDecoration(
                hintText: 'Enter your full name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Age
            const Text('Age', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(
              controller: _age,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Enter your age',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Gender
            const Text('Gender', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(border: OutlineInputBorder()),
              hint: const Text('Select your gender'),
              value: _gender,
              onChanged: (value) => setState(() => _gender = value),
              items: const [
                DropdownMenuItem(value: "male", child: Text("Male")),
                DropdownMenuItem(value: "female", child: Text("Female")),
                DropdownMenuItem(value: "other", child: Text("Other")),
              ],
            ),
            const SizedBox(height: 16),

            // Location
            const Text('Location', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), 
            TextField(
              controller: _locationController,
              readOnly: false,
              decoration: InputDecoration(
                hintText: _isFetchingLocation
                    ? 'Detecting city...'
                    : 'Enter your city',
                border: const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),
            PrimaryButton(label:  'Continue', onPressed: _saveProfile)
          ],
        ),
      ),
    );
  }
}

