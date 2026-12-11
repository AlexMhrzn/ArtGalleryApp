import 'package:flutter/material.dart';
import 'dashboard_pages.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String accountRole = 'Collector';
  bool showPassword = false;

  final Color brown = const Color(0xFF4A2B0B);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void fillCredentials(String email, String password, String role) {
    setState(() {
      emailController.text = email;
      passwordController.text = password;
      accountRole = role;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'AGMS Mobile',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Divider(
                thickness: 2,
                color: Colors.blue,
              ),

              const SizedBox(height: 12),

              const Text(
                'Art Gallery Management System',
                style: TextStyle(color: Colors.black54),
              ),

              const SizedBox(height: 24),

              Row(
                children: const [
                  Expanded(
                    child: Center(
                      child: Text(
                        'Login',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(child: Text('Register')),
                  ),
                ],
              ),

              const Divider(height: 28),

              const Text('Email Address'),

              const SizedBox(height: 7),

              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Text('Password'),

              const SizedBox(height: 7),

              TextField(
                controller: passwordController,
                obscureText: !showPassword,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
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

              const Text(
                'Account Role',
                style: TextStyle(color: Colors.black54),
              ),

              Wrap(
                spacing: 8,
                children: ['Collector', 'Artist', 'Admin'].map((role) {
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

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brown,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DashboardPage(),
                      ),
                    );
                  },
                  child: const Text('Log In'),
                ),
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot password?',
                      style: TextStyle(color: brown),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                    child: Text(
                      'Create an account',
                      style: TextStyle(color: brown),
                    ),
                  ),
                ],
              ),

              const Divider(height: 28),

              const Text(
                'STUDENT TEST CREDENTIALS',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 8),

              credentialLink(
                'Collector: alex.maharjan@agms.edu.np / curator2024',
                () {
                  fillCredentials(
                    'alex.maharjan@agms.edu.np',
                    'curator2024',
                    'Collector',
                  );
                },
              ),

              credentialLink(
                'Artist: rix.prajapati@agms.edu.np / canvas2024',
                () {
                  fillCredentials(
                    'rix.prajapati@agms.edu.np',
                    'canvas2024',
                    'Artist',
                  );
                },
              ),

              credentialLink(
                'Admin: sysadmin@agms.edu.np / galleryAdmin99',
                () {
                  fillCredentials(
                    'sysadmin@agms.edu.np',
                    'galleryAdmin99',
                    'Admin',
                  );
                },
              ),

              const SizedBox(height: 6),

              const Text(
                '* Click any link above to auto-populate fields.',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget credentialLink(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            decoration: TextDecoration.underline,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}