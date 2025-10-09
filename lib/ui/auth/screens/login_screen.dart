import 'package:expense_tracker/ui/shared/widgets/gradient_button.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Welcome Back'),
            Text('Sing in to continue to Expense Tracker'),

            // Add your login form here
            Form(
              child: Column(
                children: [
                  TextFormField(decoration: InputDecoration(labelText: 'Email')),
                  TextFormField(decoration: InputDecoration(labelText: 'Password'), obscureText: true),
                  SizedBox(height: 20),
                ],
              ),
            ),
            Row(
              children: [
                Checkbox(value: false, onChanged: (value) {}),
                Text('Remember me'),
                Spacer(),
                TextButton(onPressed: () {}, child: Text('Forgot Password?')),
              ],
            ),
            GradientButton(text: 'Sign In', icon: Icons.arrow_forward, onPressed: () {}),
            TextButton(
              onPressed: () {
                // Navigate to sign up screen
              },
              child: Text("Don't have an account? Sign Up"),
            ),

            SizedBox(height: 20),
            Text('Or continue with'),

            // Social login options
            GradientButton(text: 'Continue with Facebook', icon: Icons.facebook, onPressed: () {}),
            SizedBox(height: 10,),
            GradientButton(text: 'Continue with Google', icon: Icons.g_mobiledata, onPressed: () {}),
            SizedBox(height: 10,),
            GradientButton(text: 'Continue with Apple', icon: Icons.apple, onPressed: () {}),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: () {}, icon: Icon(Icons.facebook, color: Colors.blue)),
                IconButton(onPressed: () {}, icon: Icon(Icons.g_mobiledata, color: Colors.red)),
                IconButton(onPressed: () {}, icon: Icon(Icons.apple, color: Colors.black)),
              ],
            ),

            SizedBox(height: 20),

            // Use Biometric login option
            IconButton(onPressed: () {}, icon: Icon(Icons.fingerprint, size: 40)),

          ],
        ),
      ),
    );
  }
}
