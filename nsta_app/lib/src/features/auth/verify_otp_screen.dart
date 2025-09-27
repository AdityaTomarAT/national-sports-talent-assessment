import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sih/src/core/services/auth_service.dart';
// import '../../../src/services/auth_service.dart';
import '../../shared/widgets/buttons.dart';
import '../profile/create_profile_screen.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String verificationId;
  final String phoneNumber;
  const VerifyOtpScreen({super.key, required this.verificationId, required this.phoneNumber});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final _otp = TextEditingController();
  bool _loading = false;

  void _verify() async {
    if (_otp.text.isEmpty) {
      Get.snackbar('Error', 'Enter OTP',
        snackPosition: SnackPosition.BOTTOM);
    }
    setState(() => _loading = true);
    await AuthService.verifyOtp(
      verificationId: widget.verificationId,
      smsCode: _otp.text.trim(),
      onSuccess: () {
        setState(() => _loading = false);
        Get.offAll(() => const CreateProfileScreen());
      },
      onError: (msg) {
        setState(() => _loading = false);
        Get.snackbar('Error', msg, snackPosition: SnackPosition.BOTTOM);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Verify ${widget.phoneNumber}')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          TextField(controller: _otp,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(hintText: 'Enter OTP')),
          const SizedBox(height: 16),
          PrimaryButton(
            label: _loading ? 'Verifying...' : 'Verify OTP',
            onPressed: _loading ? null : _verify,
          ),
        ]),
      ),
    );
  }
}
