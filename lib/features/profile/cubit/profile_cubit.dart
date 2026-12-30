import 'package:country_picker/country_picker.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:newelgandy/core/datasource/local_data/user_repository.dart';
import 'package:newelgandy/core/user_model.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileState());

  void pickImage(ImageSource source) async {
    final file = await ImagePicker().pickImage(source: source);
    emit(state.copyWith(selectedImage: file));
  }

  void getUserData() {
    final UserModel? user = UserRepository().getUser();
    emit(
      state.copyWith(
        userName: user?.name ?? '',
        countryName: user?.countryName,
      ),
    );
  }

  Future<void> saveCountry(Country country) async {
    await UserRepository().updateUser(countryName: country.name);
    emit(state.copyWith(countryName: country.name));
  }
}
