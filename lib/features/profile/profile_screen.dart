import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/datasource/local_data/preferences_manger.dart';
import 'package:newelgandy/core/datasource/local_data/user_repository.dart';
import 'package:newelgandy/core/widgets/custom_svg_picture.dart';
import 'package:newelgandy/features/auth/login_screen.dart';
import 'package:newelgandy/features/profile/bottom_sheet/profile_info_bottom_sheet.dart';
import 'package:newelgandy/features/profile/cubit/profile_cubit.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => ProfileCubit()..getUserData(),
      child: Scaffold(
        appBar: AppBar(title: Text('Profile'), centerTitle: true),
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: AppSizes.h24,
              horizontal: AppSizes.w12,
            ),
            child: BlocBuilder<ProfileCubit,ProfileState>(
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          backgroundImage: state.selectedImage == null
                              ? AssetImage('assets/images/person.png')
                              : FileImage(File(state.selectedImage!.path)),
                          radius: AppSizes.r60,
                          backgroundColor: Colors.transparent,
                        ),
                        GestureDetector(
                          onTap: () {
                            showImageSourceDialog(context);
                          },
                          child: Container(
                            height: AppSizes.h45,
                            width: AppSizes.w45,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Icon(Icons.camera_alt),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSizes.pw8),
                    Text(
                      state.userName ?? '',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: AppSizes.sp16,
                      ),
                    ),
                    SizedBox(height: AppSizes.ph16),
                    _buildProfileItem(
                      'Personal Info',
                      'assets/images/person_svg.svg',
                      () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => ProfileInfoBottomSheet(),
                          backgroundColor: Colors.transparent,
                          isScrollControlled: true,
                        ).then((value) {
                          context.read<ProfileCubit>().getUserData();
                        });
                      },
                    ),
                    _buildProfileItem(
                      'Language',
                      'assets/images/language.svg',
                      () {},
                    ),
                    _buildProfileItem(
                      state.countryName ?? 'Country',
                      'assets/images/country.svg',
                      () {
                        showCountryPicker(
                          context: context,
                          onSelect: (Country country) {
                            context.read<ProfileCubit>().saveCountry(country);
                          },
                        );
                      },
                    ),
                    _buildProfileItem(
                      'Terms & Conditions',
                      'assets/images/terms & conditions.svg',
                      () {},
                    ),
                    _buildProfileItem(
                      'Logout',
                      'assets/images/logout_Icon.svg',
                      color: Color(0xffC53030),
                      withDivider: false,
                      () async {
                        await UserRepository().clearAll();
                        await PreferencesManger().clear();
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void showImageSourceDialog(BuildContext context) {
    final controller = context.read<ProfileCubit>();
    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: Text(
            'Select Image Source',
            style: TextStyle(fontSize: AppSizes.sp16),
          ),
          children: [
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
                controller.pickImage(ImageSource.camera);
              },
              padding: EdgeInsets.all(AppSizes.pw16),
              child: Row(
                children: [
                  Icon(Icons.camera_alt),
                  SizedBox(width: AppSizes.pw8),
                  Text('Camera', style: TextStyle(fontSize: AppSizes.pw16)),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);

                controller.pickImage(ImageSource.gallery);
              },
              padding: EdgeInsets.all(AppSizes.pw16),
              child: Row(
                children: [
                  Icon(Icons.photo_library),
                  SizedBox(width: AppSizes.pw8),
                  Text('Gallery', style: TextStyle(fontSize: AppSizes.pw16)),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildProfileItem(
    String title,
    String path,
    Function onTap, {
    Color color = const Color(0xff161F1B),
    bool withDivider = true,
  }) {
    return Column(
      children: [
        ListTile(
          onTap: () => onTap(),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: AppSizes.sp16,
              color: color,
            ),
          ),
          leading: CustomSvgPicture.withoutColor(path: path),
          trailing: CustomSvgPicture.withoutColor(
            path: 'assets/images/arrow_Icon.svg',
            height: AppSizes.w16,
            width: AppSizes.w16,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: AppSizes.pw8),
        ),
        if (withDivider) Divider(color: Colors.grey.shade500),
      ],
    );
  }
}
