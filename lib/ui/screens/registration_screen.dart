import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskmanagement/data/network_caller.dart';
import 'package:taskmanagement/data/urls.dart';
import 'package:taskmanagement/data/auth_utility.dart';
import 'package:taskmanagement/ui/widgets/screen_background.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _signUpInProgress = false;

  Future<void> register() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() {
      _signUpInProgress = true;
    });

    final Map<String, dynamic> requestBody = {
      "email": _emailController.text.trim(),
      "firstName": _firstNameController.text.trim(),
      "lastName": _lastNameController.text.trim(),
      "mobile": _mobileController.text.trim(),
      "password": _passwordController.text,
      "photo": "" // Optional or handled later
    };

    final NetworkResponse response = await NetworkCaller.postRequest(Urls.registration, requestBody);
    
    setState(() {
      _signUpInProgress = false;
    });

    if (response.isSuccess && response.body['status'] == 'success') {
      // Auto login after successful registration
      final loginResponse = await NetworkCaller.postRequest(Urls.login, {
        "email": _emailController.text.trim(),
        "password": _passwordController.text
      });

      if (loginResponse.isSuccess && loginResponse.body['status'] == 'success') {
        String token = loginResponse.body['token'];
        String email = _emailController.text.trim();
        if(loginResponse.body['data'] != null && loginResponse.body['data'] is String) {
          email = loginResponse.body['data'];
        }
        await AuthUtility.saveUserInfo(token, email);
        Get.snackbar('Success', 'Registration successful!', backgroundColor: Colors.green, colorText: Colors.white);
        Get.offAllNamed('/main');
      } else {
        Get.snackbar('Success', 'Registration successful! Please login.', backgroundColor: Colors.green, colorText: Colors.white);
        Get.offAllNamed('/login');
      }
    } else {
      String errorMessage = 'Registration failed!';
      if (response.errorMessage != null) {
        errorMessage = response.errorMessage!;
      } else if (response.body != null && response.body['data'] is String) {
        errorMessage = response.body['data'];
      }
      Get.snackbar('Error', errorMessage, backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 64),
                const Text('Join With Us', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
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
                        controller: _firstNameController,
                        decoration: const InputDecoration(hintText: 'First Name'),
                        validator: (value) => value?.isEmpty ?? true ? 'Enter first name' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _lastNameController,
                        decoration: const InputDecoration(hintText: 'Last Name'),
                        validator: (value) => value?.isEmpty ?? true ? 'Enter last name' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _mobileController,
                        decoration: const InputDecoration(hintText: 'Mobile'),
                        keyboardType: TextInputType.phone,
                        validator: (value) => value?.isEmpty ?? true ? 'Enter mobile' : null,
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
                        child: _signUpInProgress 
                            ? const Center(child: CircularProgressIndicator()) 
                            : ElevatedButton(
                                onPressed: register,
                                child: const Icon(Icons.arrow_forward_ios),
                              ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Have an account?", style: TextStyle(color: Colors.black54)),
                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: const Text('Sign in', style: TextStyle(color: Colors.green)),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
