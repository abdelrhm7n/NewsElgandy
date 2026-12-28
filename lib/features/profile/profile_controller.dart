import 'package:country_picker/country_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:newelgandy/core/datasource/local_data/preferences_manger.dart';
import 'package:newelgandy/core/datasource/local_data/user_repository.dart';
import 'package:newelgandy/core/mixin/safe_notify_mixin.dart';
import 'package:newelgandy/core/user_model.dart';

class ProfileController extends ChangeNotifier with SafeNotifyMixin {
  XFile? selectedImage;
  String? userName;
  String? countryName;
  void pickImage(ImageSource source) async {
    selectedImage = await ImagePicker().pickImage(source: source);
    safeNotify();
  }

  getUserData() {
    final UserModel? user=UserRepository().getUser();
    userName=user?.name??'';
    countryName=user?.countryName;


    safeNotify();
  }

  saveCountry(Country country) async {
    await PreferencesManger().setString('country_name', country.name);
    countryName = country.name;
    safeNotify();
  }
}
