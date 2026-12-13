import 'package:flutter/material.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/datasource/local_data/preferences_manger.dart';
import 'package:newelgandy/core/widgets/custom_text_form_field.dart';
import 'package:newelgandy/features/auth/register_screen.dart';
import 'package:newelgandy/features/navigation/navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  String? errorMassage;
  bool isLoading = false;

  void login() async {
    setState(() {
      errorMassage = null;
      isLoading = true;
    });
    await Future.delayed(Duration(seconds: 3));
    final saveEmail = PreferencesManger().getString('user_email');
    final savePassword = PreferencesManger().getString('user_password');
    if (saveEmail == null || savePassword == null) {
      setState(() {
        errorMassage = 'No Account Found Please Register First';
        isLoading = false;
      });
      return;
    }
    if (saveEmail != emailController.text ||
        savePassword != passwordController.text) {
      setState(() {
        errorMassage = 'Incorrect Email or Password';
        isLoading = false;
      });
      return;
    }
    await PreferencesManger().setBool('is_logged_in', true);
    setState(() {
      isLoading = true;
    });
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => NavigationScreen()),
    );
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
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSizes.ph8),
          child: Form(
            key: _key,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: AppSizes.h45,
                  ),
                ),
                SizedBox(height: AppSizes.ph20),
                Text(
                  'Welcome to Newts',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: AppSizes.sp20,
                    color: Color(0xff363636),
                  ),
                ),
                SizedBox(height: AppSizes.ph20),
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
                SizedBox(height: AppSizes.ph20),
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
                if (errorMassage != null) Text(errorMassage!),
                SizedBox(height: AppSizes.ph25),
                SizedBox(
                  width: double.infinity,
                  height: AppSizes.h45,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_key.currentState?.validate() ?? false) {
                        login();
                      }
                    },
                    child: isLoading
                        ? CircularProgressIndicator(color: Colors.black)
                        : Text('Sign In'),
                  ),
                ),
                SizedBox(height: 35),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don’t have an account ?',
                      style: TextStyle(
                        fontSize: AppSizes.sp16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RegisterScreen(),
                          ),
                        );
                      },
                      child: Text('Sign Up'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
