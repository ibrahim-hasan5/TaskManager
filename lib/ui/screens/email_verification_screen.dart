import 'package:flutter/material.dart';
import 'package:taskmanagement/data/network_caller.dart';
import 'package:taskmanagement/data/urls.dart';
import 'package:taskmanagement/ui/screens/otp_verification_screen.dart';
import 'package:taskmanagement/ui/widgets/screen_background.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _verificationInProgress = false;

  Future<void> verifyEmail() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) return;

    setState(() { _verificationInProgress = true; });
    final response = await NetworkCaller.getRequest(Urls.recoverVerifyEmail(email));
    setState(() { _verificationInProgress = false; });

    if (!mounted) return;

    if (response.isSuccess && response.body['status'] == 'success') {
      Navigator.push(context, MaterialPageRoute(builder: (context) => OtpVerificationScreen(email: email)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email verification failed!'), backgroundColor: Colors.red),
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
              const Text('Your Email Address', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('A 6 digit verification pin will send to your email address', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 16),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(hintText: 'Email'),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: _verificationInProgress 
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        onPressed: verifyEmail,
                        child: const Icon(Icons.arrow_forward_ios),
                      ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Have account?", style: TextStyle(color: Colors.black54)),
                  TextButton(
                    onPressed: () { Navigator.pop(context); },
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
