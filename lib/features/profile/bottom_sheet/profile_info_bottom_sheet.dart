import 'package:flutter/material.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/datasource/local_data/preferences_manger.dart';
import 'package:newelgandy/core/datasource/local_data/user_repository.dart';
import 'package:newelgandy/core/user_model.dart';
import 'package:newelgandy/core/widgets/custom_text_form_field.dart';

class ProfileInfoBottomSheet extends StatefulWidget {
  const ProfileInfoBottomSheet({super.key});

  @override
  State<ProfileInfoBottomSheet> createState() => _ProfileInfoBottomSheetState();
}

class _ProfileInfoBottomSheetState extends State<ProfileInfoBottomSheet> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  void loadUserData() {
    final UserModel? user = UserRepository().getUser();
    userNameController.text = user?.name ?? '';
    emailController.text = user?.email ?? '';
  }

  void saveUserData() async {
    if (_key.currentState?.validate() ?? false) {
      UserRepository().updateUser(
        name: userNameController.text,
        email: emailController.text,
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppSizes.r16),
          topRight: Radius.circular(AppSizes.r16),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSizes.ph16),
        child: Form(
          key: _key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: AppSizes.w32,
                  height: AppSizes.h4,
                  decoration: BoxDecoration(
                    color: Color(0xff363636),
                    borderRadius: BorderRadius.circular(AppSizes.r60),
                  ),
                ),
              ),
              SizedBox(height: AppSizes.ph16),
              Text(
                'Profile Info',
                style: TextStyle(
                  fontSize: AppSizes.sp16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: AppSizes.h56),
              CustomTextFormField(
                controller: userNameController,
                hintText: 'enter your user name',
                title: 'User Name',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Enter Your User Name';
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
              SizedBox(height: AppSizes.h56),
              ElevatedButton(
                onPressed: () {
                  saveUserData();
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(MediaQuery.of(context).size.height, 50),
                ),
                child: Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
