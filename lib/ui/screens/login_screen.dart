import 'package:flutter/material.dart';
import 'package:taskmanagement/data/auth_utility.dart';
import 'package:taskmanagement/data/network_caller.dart';
import 'package:taskmanagement/data/urls.dart';
import 'package:taskmanagement/ui/screens/registration_screen.dart';
import 'package:taskmanagement/ui/screens/email_verification_screen.dart';
import 'package:taskmanagement/ui/widgets/screen_background.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _loginInProgress = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<void> login() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() {
      _loginInProgress = true;
    });

    final Map<String, dynamic> requestBody = {
      "email": _emailController.text.trim(),
      "password": _passwordController.text
    };

    final NetworkResponse response = await NetworkCaller.postRequest(Urls.login, requestBody);
    
    setState(() {
      _loginInProgress = false;
    });

    if (!mounted) return;

    if (response.isSuccess) {
      if (response.body['status'] == 'success') {
        String token = response.body['token'];
        String email = _emailController.text.trim();
        if(response.body['data'] != null && response.body['data'] is String) {
          email = response.body['data'];
        }
        await AuthUtility.saveUserInfo(token, email);
        if (mounted) Navigator.pushReplacementNamed(context, '/main');
      } else {
        String errorMsg = 'Login failed! Incorrect credentials.';
        if (response.body['data'] is String) errorMsg = response.body['data'];
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMsg), backgroundColor: Colors.red));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login failed! Check your internet connection or API.'), backgroundColor: Colors.red),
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
              const Text('Get Started With', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
              const SizedBox(height: 16),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(hintText: 'Email'),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) => value?.isEmpty ?? true ? 'Enter email' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _passwordController,
                      decoration: const InputDecoration(hintText: 'Password'),
                      obscureText: true,
                      validator: (value) => value?.isEmpty ?? true ? 'Enter password' : null,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: _loginInProgress 
                          ? const Center(child: CircularProgressIndicator()) 
                          : ElevatedButton(
                              onPressed: login,
                              child: const Icon(Icons.arrow_forward_ios),
                            ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const EmailVerificationScreen()));
                  },
                  child: const Text('Forgot Password?', style: TextStyle(color: Colors.grey)),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?", style: TextStyle(color: Colors.black54)),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const RegistrationScreen()));
                    },
                    child: const Text('Sign up', style: TextStyle(color: Colors.green)),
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
