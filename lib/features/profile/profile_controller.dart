import 'package:country_picker/country_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:newelgandy/core/datasource/local_data/preferences_manger.dart';
import 'package:newelgandy/core/mixin/safe_notify_mixin.dart';

class ProfileController extends ChangeNotifier with SafeNotifyMixin {
  XFile? selectedImage;
  String? userName;
  String? countryName;
  void pickImage(ImageSource source) async {
    selectedImage = await ImagePicker().pickImage(source: source);
    safeNotify();
  }

  getUserData() {
    userName = PreferencesManger().getString('user_name') ?? '';
    countryName = PreferencesManger().getString('country');

    safeNotify();
  }

  saveCountry(Country country) async {
    await PreferencesManger().setString('country', country.name);
    countryName = country.name;
    safeNotify();
  }
}
