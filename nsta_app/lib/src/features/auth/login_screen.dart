import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sih/src/core/services/auth_service.dart';
import 'package:sih/src/features/auth/signup_screen.dart';
import 'package:sih/src/features/homescreen/dashboard_screen.dart';
// import '../../../src/services/auth_service.dart';
import '../../shared/widgets/buttons.dart';
import '../profile/create_profile_screen.dart';
import 'verify_otp_screen.dart';

enum AuthMode { phone, email }

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  AuthMode _mode = AuthMode.phone;
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _loading = false;

  void _show(String msg) =>
      Get.snackbar('Info', msg, snackPosition: SnackPosition.BOTTOM);

  Future<void> _onSuccess() async {
    final box = GetStorage();
    final FirebaseFirestore _firestore = FirebaseFirestore.instance;
    final userId = box.read('userId');

    print("User Id in the success function: $userId");

    final doc = await _firestore.collection('users').doc(userId).get();

    if (doc.exists) {
      final data = doc.data();
      final height = data?['height'];
      final weight = data?['weight'];

      if (height != null &&
          height.toString().isNotEmpty &&
          weight != null &&
          weight.toString().isNotEmpty) {
        Get.offAll(() => const DashboardScreen());
        return;
      }
    }

    Get.offAll(() => const CreateProfileScreen());
  }

  Future<void> _handlePhone() async {
    if (_phone.text.trim().isEmpty) return _show('Enter phone + country code');
    setState(() => _loading = true);
    await AuthService.sendOtp(
      phone: _phone.text.trim(),
      onCodeSent: (id) {
        setState(() => _loading = false);
        Get.to(() => VerifyOtpScreen(
            verificationId: id, phoneNumber: _phone.text.trim()));
      },
      onError: (msg) {
        setState(() => _loading = false);
        _show(msg);
      },
      onAutoVerified: () {
        setState(() => _loading = false);
        _onSuccess();
      },
    );
  }

  Future<void> _handleEmail() async {
    final box = GetStorage();
    if (_email.text.isEmpty || _pass.text.isEmpty) {
      return _show('Enter email & password');
    }
    setState(() => _loading = true);

    await AuthService.signInWithEmail(
      email: _email.text.trim(),
      password: _pass.text,
      onSuccess: () async {
        try {
          // Fetch the Firestore user document using the email
          final query = await FirebaseFirestore.instance
              .collection('users')
              .where('email', isEqualTo: _email.text.trim())
              .limit(1)
              .get();

          if (query.docs.isNotEmpty) {
            final userDoc = query.docs.first;
            final userId = userDoc['userId'] ?? '';

            // Store the same numeric userId in GetStorage
            box.write('userId', userId);
            print('User id is stored $userId');
          }

          setState(() {
            _loading = false;
            _onSuccess();
          });
        } catch (e) {
          setState(() => _loading = false);
          _show('Failed to retrieve user data');
        }
      },
      onError: (msg) {
        setState(() => _loading = false);
        _show(msg);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: const [
                        Text('EN',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        SizedBox(width: 8),
                        Text('|'),
                        SizedBox(width: 8),
                        Text('हिंदी'),
                      ]),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.125),
                  Container(
                    height: 140,
                    width: 140,
                    decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(20)),
                    child: const Icon(Icons.sports_martial_arts,
                        size: 60, color: Colors.green),
                  ),
                  const SizedBox(height: 24),
                  const Text('Discover Your Potential',
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 24),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    ChoiceChip(
                        label: const Text('Phone'),
                        selected: _mode == AuthMode.phone,
                        onSelected: (_) =>
                            setState(() => _mode = AuthMode.phone)),
                    const SizedBox(width: 12),
                    ChoiceChip(
                        label: const Text('Email'),
                        selected: _mode == AuthMode.email,
                        onSelected: (_) =>
                            setState(() => _mode = AuthMode.email)),
                  ]),
                  const SizedBox(height: 12),
                  if (_mode == AuthMode.phone) ...[
                    TextField(
                      controller: _phone,
                      keyboardType: TextInputType.phone,
                      decoration:
                          const InputDecoration(hintText: 'Phone (+91...)'),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: MediaQuery.of(context).size.height / 40,
                    ),
                    PrimaryButton(
                      label: _loading ? 'Sending...' : 'Send OTP',
                      onPressed: _loading ? null : _handlePhone,
                    ),
                  ] else ...[
                    TextField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(hintText: 'Email'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _pass,
                      obscureText: true,
                      decoration: const InputDecoration(hintText: 'Password'),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: MediaQuery.of(context).size.height / 40,
                    ),
                    PrimaryButton(
                      label: _loading ? 'Please wait...' : 'Sign In / Register',
                      onPressed: _loading ? null : _handleEmail,
                    ),
                  ],
                  const SizedBox(height: 12),
                  Center(
                      child: InkWell(
                    onTap: () => {Get.to(() => const SignUpScreen())},
                    child: const Text('New here? Create Account',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  )),
                ]),
          ),
        ),
      ),
    );
  }
}
