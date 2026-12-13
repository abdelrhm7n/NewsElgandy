import 'package:flutter/material.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/datasource/local_data/preferences_manger.dart';
import 'package:newelgandy/features/navigation/navigation_screen.dart';

import '../../core/widgets/custom_text_form_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey();
  String? errorMassage;
  bool isLoading = false;

  void register() async {
    setState(() {
      isLoading = true;
      errorMassage = null;
    });
    final saveEmail = PreferencesManger().getString('user_email');
    if (saveEmail != null && saveEmail == emailController.text.trim()) {
      setState(() {
        errorMassage = 'User Already Register';
        isLoading = false;
      });
    } else {
      await PreferencesManger().setString('user_email', emailController.text);
      await PreferencesManger().setString('user_name', userNameController.text);
      await PreferencesManger().setString(
        'user_password',
        passwordController.text,
      );
      await PreferencesManger().setBool('is_logged_in', true);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => NavigationScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background_image.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSizes.ph8),
          child: Form(
            key: _key,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: AppSizes.h56),

                  Center(
                    child: Image.asset(
                      'assets/images/logo.png',
                      height: AppSizes.h45,
                    ),
                  ),
                  SizedBox(height: AppSizes.ph30),
                  Text(
                    'Welcome to Newts',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: AppSizes.sp20,
                      color: Color(0xff363636),
                    ),
                  ),
                  SizedBox(height: AppSizes.h56),
                  CustomTextFormField(
                    controller: userNameController,
                    hintText: 'enter your user name',
                    title: 'User Name',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter Your Password';
                      }
                    },
                  ),
                  SizedBox(height: AppSizes.h15),

                  CustomTextFormField(
                    controller: emailController,
                    hintText: 'enter your email',
                    title: 'Email',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter Your Email';
                      }
                      final regex = RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      );
                      if (!regex.hasMatch(value)) {
                        return 'Please Enter Valid Email';
                      } else {
                        return null;
                      }
                    },
                  ),
                  SizedBox(height: AppSizes.h15),
                  CustomTextFormField(
                    controller: passwordController,
                    hintText: 'enter your password',
                    title: 'Password',
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter Your Password';
                      }
                    },
                  ),
                  SizedBox(height: AppSizes.h15),

                  CustomTextFormField(
                    controller: confirmPasswordController,
                    hintText: 'enter your email',
                    title: 'Confirm Password',
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter Your Password';
                      }
                    },
                  ),
                  if (errorMassage != null) Text(errorMassage!),
                  SizedBox(height: AppSizes.ph25),
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_key.currentState?.validate() ?? false) {
                          register();
                        }
                      },
                      child: Text('Sign Up'),
                    ),
                  ),
                  SizedBox(height: AppSizes.ph35),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Have an account ?',
                        style: TextStyle(
                          fontSize: AppSizes.sp16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Sign Ip'),
                      ),
                    ],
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
