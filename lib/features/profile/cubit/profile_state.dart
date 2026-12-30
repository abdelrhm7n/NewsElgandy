part of 'profile_cubit.dart';

class ProfileState extends Equatable {
  const ProfileState({this.selectedImage, this.userName, this.countryName});

  final XFile? selectedImage;
  final String? userName;
  final String? countryName;

  ProfileState copyWith({
    XFile? selectedImage,
    String? userName,
    String? countryName,
  }) {
    return ProfileState(
      selectedImage: selectedImage ?? this.selectedImage,
      userName: userName ?? this.userName,
      countryName: countryName ?? this.countryName,
    );
  }

  @override
  List<Object?> get props => [selectedImage, userName, countryName];
}
