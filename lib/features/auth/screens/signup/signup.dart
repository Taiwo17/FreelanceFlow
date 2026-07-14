import 'package:flutter/material.dart';
import 'package:freelanceflow/features/auth/screens/signin/signin.dart';
import 'package:freelanceflow/features/auth/screens/signup/styles/text_syle.dart';
import 'package:freelanceflow/features/auth/screens/signup/widget/button_field.dart';
import 'package:freelanceflow/features/auth/screens/signup/widget/input_field.dart';
import 'package:freelanceflow/features/auth/screens/signup/widget/social_login.dart';
import 'package:freelanceflow/features/freelancers/screens/dashboard/freelancer_dashboard.dart';
import 'package:freelanceflow/features/main/screen/main_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/gestures.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  // text editing field
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPwController = TextEditingController();

  bool _isChecked = false;

  void googleSignIn() {}
  void gitHubSignIn() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xffC1C6D6),
        title: Text(
          'FreelanceFlow',
          style: GoogleFonts.inter(
            textStyle: TextStyle(
              color: Color(0xff005BBF),
              fontWeight: FontWeight.bold,
              fontSize: 22,
              letterSpacing: -0.22,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // The sign up form
            Padding(
              padding: const EdgeInsets.only(
                top: 40,
                left: 16,
                right: 16,
                bottom: 32,
              ),
              child: Container(
                // height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: BoxBorder.all(width: 1, color: Color(0xffC1C6D6)),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    // Create an account text
                    children: [
                      Text('Create Account', style: STextStyle.headingText),
                      const SizedBox(height: 8),
                      Text(
                        'Start your professional journey today.',
                        style: STextStyle.subtitleText,
                      ),
                      const SizedBox(height: 32),

                      // Full name text and input
                      Text('Full Name', style: STextStyle.labelInputText),

                      SizedBox(height: 8),

                      InputField(
                        controller: fullNameController,
                        obscureText: false,
                        hintText: 'John Doe',
                        prefixIcon: Icon(Icons.person),
                      ),

                      const SizedBox(height: 16),

                      // Email text and input
                      Text('Email', style: STextStyle.labelInputText),

                      SizedBox(height: 8),

                      InputField(
                        controller: emailController,
                        obscureText: false,
                        hintText: 'john@example.com',
                        prefixIcon: Icon(Icons.email),
                      ),

                      const SizedBox(height: 16),

                      // password text and input
                      Text('Password', style: STextStyle.labelInputText),

                      SizedBox(height: 8),

                      InputField(
                        controller: passwordController,
                        obscureText: false,
                        hintText: '.......',
                        prefixIcon: Icon(Icons.lock),
                      ),

                      const SizedBox(height: 16),

                      // password text and input
                      Text(
                        'Confirm Password',
                        style: STextStyle.labelInputText,
                      ),

                      SizedBox(height: 8),

                      InputField(
                        controller: confirmPwController,
                        obscureText: false,
                        hintText: '.......',
                        prefixIcon: Icon(Icons.lock_outline_rounded),
                      ),

                      SizedBox(height: 16),

                      // check box, privacy policy and term of services
                      Row(
                        children: [
                          Checkbox(
                            value: _isChecked,
                            onChanged: (value) {
                              setState(() {
                                _isChecked = value!;
                              });
                            },
                          ),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: const TextStyle(color: Colors.black),
                                children: [
                                  const TextSpan(text: "I agree to the "),
                                  TextSpan(
                                    text: "Terms & Conditions",
                                    style: STextStyle.termAndCondtion,
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // Open Terms
                                      },
                                  ),
                                  const TextSpan(text: " and "),
                                  TextSpan(
                                    text: "Privacy Policy",
                                    style: STextStyle.termAndCondtion,
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // Open Privacy Policy
                                      },
                                  ),
                                  const TextSpan(
                                    text: " regarding my data usage.",
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Sign up
                      ButtonField(
                        text: 'Sign up',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MainScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 32),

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
                            onTap: googleSignIn,
                          ),
                          const SizedBox(height: 10),
                          SocialLogin(
                            imagePath: 'assets/images/github.png',
                            text: 'GitHub',
                            onTap: gitHubSignIn,
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(color: Colors.black),
                            children: [
                              const TextSpan(
                                text: "Already have an account?  ",
                              ),
                              TextSpan(
                                text: "Sign in",
                                style: STextStyle.termAndCondtion,
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Open Terms
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Signin(),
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

            // footer bottom
            Container(
              decoration: BoxDecoration(color: Color(0xffC1C6D6)),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 15.0, bottom: 20),
                  child: Column(
                    children: [
                      Text('© 2024 FreelanceFlow. All rights reserved.'),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Legal.'),
                          const SizedBox(width: 16),
                          Text('Contact.'),
                          const SizedBox(width: 16),
                          Text('Security.'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // SizedBox(height: 50)
          ],
        ),
      ),
    );
  }
}
