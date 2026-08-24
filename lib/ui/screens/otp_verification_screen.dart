import 'package:flutter/material.dart';
import 'package:taskmanagement/data/network_caller.dart';
import 'package:taskmanagement/data/urls.dart';
import 'package:taskmanagement/ui/screens/reset_password_screen.dart';
import 'package:taskmanagement/ui/widgets/screen_background.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String email;
  const OtpVerificationScreen({super.key, required this.email});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();
  bool _verificationInProgress = false;

  Future<void> verifyOtp() async {
    final otp = _otpController.text.trim();
    if (otp.isEmpty) return;

    setState(() { _verificationInProgress = true; });
    final response = await NetworkCaller.getRequest(Urls.recoverVerifyOTP(widget.email, otp));
    setState(() { _verificationInProgress = false; });

    if (!mounted) return;

    if (response.isSuccess && response.body['status'] == 'success') {
      Navigator.push(context, MaterialPageRoute(
        builder: (context) => ResetPasswordScreen(email: widget.email, otp: otp),
      ));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('OTP verification failed!'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('PIN Verification', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('A 6 digit verification pin will send to your email address', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 16),
              TextField(
                controller: _otpController,
                decoration: const InputDecoration(hintText: 'PIN'),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: _verificationInProgress 
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        onPressed: verifyOtp,
                        child: const Text('Verify'),
                      ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Have account?", style: TextStyle(color: Colors.black54)),
                  TextButton(
                    onPressed: () { Navigator.pushReplacementNamed(context, '/login'); },
                    child: const Text('Sign in', style: TextStyle(color: Colors.green)),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
