import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  String accountRole = 'Collector';
  bool showPassword = false;

  final Color brown = const Color(0xFF4A2B0B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Account'),
        backgroundColor: brown,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Art Gallery Management System'),

            const SizedBox(height: 24),

            const Text('Full Name'),

            const SizedBox(height: 7),

            const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter your full name',
              ),
            ),

            const SizedBox(height: 16),

            const Text('Email Address'),

            const SizedBox(height: 7),

            const TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter your email',
              ),
            ),

            const SizedBox(height: 16),

            const Text('Password'),

            const SizedBox(height: 7),

            TextField(
              obscureText: !showPassword,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: 'Create a password',
                suffixIcon: TextButton(
                  onPressed: () {
                    setState(() {
                      showPassword = !showPassword;
                    });
                  },
                  child: Text(
                    showPassword ? 'Hide' : 'Show',
                    style: TextStyle(color: brown),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            const Text('Account Role'),

            Wrap(
              spacing: 8,
              children: ['Collector', 'Artist'].map((role) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Radio<String>(
                      value: role,
                      groupValue: accountRole,
                      activeColor: brown,
                      onChanged: (value) {
                        setState(() {
                          accountRole = value!;
                        });
                      },
                    ),
                    Text(role),
                  ],
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brown,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sign up button pressed')),
                  );
                  Navigator.pushReplacementNamed(context, '/dashboard');
                },
                child: const Text('Create Account'),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/login');
                },
                child: Text(
                  'Already have an account? Log In',
                  style: TextStyle(color: brown),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}