import 'package:flutter/material.dart';
import 'package:freelanceflow/features/auth/screens/signin/widgets/signin_input_field.dart';
import 'package:freelanceflow/features/auth/screens/signup/signup.dart';
import 'package:freelanceflow/features/auth/screens/signup/styles/text_syle.dart';
import 'package:freelanceflow/features/auth/screens/signup/widget/button_field.dart';
import 'package:freelanceflow/features/auth/screens/signup/widget/social_login.dart';
import 'package:flutter/gestures.dart';
import 'package:freelanceflow/features/freelancers/screens/dashboard/freelancer_dashboard.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9F9FF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 30.0, bottom: 30),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Image.asset('assets/images/freelancelogo.png'),

                  Text('FreelanceFlow', style: STextStyle.headingText),
                  const SizedBox(height: 8),
                  Text(
                    'The professional workspace for modern creators',
                    style: STextStyle.subtitleText,
                    textAlign: TextAlign.center,
                  ),
                  // const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 40,
                      left: 16,
                      right: 16,
                      bottom: 32,
                    ),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: BoxBorder.all(
                          width: 1,
                          color: Color(0xffC1C6D6),
                        ),
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Email text and input
                            Text('Email', style: STextStyle.labelInputText),
                            SizedBox(height: 8),

                            // Email Input
                            SigninInputField(
                              controller: emailController,
                              hintText: 'name@company.com',
                              obscureText: false,
                              prefixIcon: Icon(Icons.email),
                            ),

                            const SizedBox(height: 16),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Full Name',
                                  style: STextStyle.labelInputText,
                                ),
                                TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    'Forgot Password?',
                                    style: STextStyle.forgotInputText,
                                  ),
                                ),
                              ],
                            ),

                            SigninInputField(
                              controller: passwordController,
                              hintText: 'Enter your password',
                              obscureText: true,
                              prefixIcon: Icon(Icons.lock),
                              enableVisibilityToggle: true,
                            ),

                            const SizedBox(height: 24),

                            ButtonField(
                              text: 'Sign in',
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        FreelancerDashboardScreen(),
                                  ),
                                );
                              },
                            ),

                            const SizedBox(height: 24),

                            // continue with us text
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(child: Divider(thickness: 2)),
                                const SizedBox(width: 15),
                                Text(
                                  'OR CONTINUE WITH',
                                  style: STextStyle.continueText,
                                ),
                                const SizedBox(width: 15),
                                Expanded(child: Divider(thickness: 2)),
                              ],
                            ),

                            const SizedBox(height: 32),

                            // social login
                            Column(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SocialLogin(
                                  imagePath: 'assets/images/google_img.png',
                                  text: 'Google',
                                  onTap: () {},
                                ),
                                const SizedBox(height: 10),
                                SocialLogin(
                                  imagePath: 'assets/images/github.png',
                                  text: 'GitHub',
                                  onTap: () {},
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: const TextStyle(color: Colors.black),
                        children: [
                          const TextSpan(
                            text: "Don't have an account?  ",
                          ),
                          TextSpan(
                            text: "Create an account",
                            style: STextStyle.termAndCondtion,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                // Open Terms
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Signup(),
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
