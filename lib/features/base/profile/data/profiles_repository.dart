import 'dart:io';
import 'dart:math';

import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/date_select.dart';
import 'package:vaishnav_bandhan/core/utils/pick_image.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/base/profile/data/profile_data_source.dart';

import '../../../../core/utils/utils.dart';

class ProfilesRepository extends GetxController {
  static ProfilesRepository get instance =>
      Get.isRegistered() ? Get.find() : Get.put(ProfilesRepository());
  final UserRepository _userRepository = UserRepository.instance;
  final ProfileDataSource _profileDataSource = ProfileDataSourceImpl();
  /*
  void autoFill() {
    namecontroller.text = "Rahul Soni";
    datecontroller.text = "2025-01-11";
    heightcontroller.text = "20";
    weightcontroller.text = "30";
    educationcontroller.text = "10th pass";
    occupationcontroller.text = "Worker";
    incomecontroller.text = "30000 per month";
    selfgotrcontroller.text = "vv";
    metarnalgotrcontroller.text = "vv";
    aboutcontroller.text = "vv";
    addresscontroller.text = "mandsaur";
    fathernamecontroller.text = "mp rrrrr";
    fatheroccucontroller.text = "workee";
    mothernamecontroller.text = "mrs kkkkkkk";
    motheroccucontroller.text = "workerrr";
    brothercontroller.text = "1";
    sistercontroller.text = "2";
    contactnocontroller.text = "1922285656";
    emailcontroller.text = "kts@gmail.com";
    secaddresscontroller.text = "Mandsaur";
    // selectValue.value =;

    selectMaglikValue.value = "Yes";
    selectValue.value = "Self";
    selectGender.value = "Male";
    selectMaritStatus.value = "Single";
    imageUrl.value = "";
  }
*/

  File? selectImage;
  final imageUrl = "".obs;
  final profileId = 0.obs;
  final isImageSelected = false.obs;

  final GlobalKey<FormState> formSumbitKey = GlobalKey<FormState>();

  final isLoading = false.obs;

  final selectValue = "Self".obs;
  List<String> selectUser = ["-----", "Self", "Son", "Daughter"];
  setSelectValue(newValue) => selectValue.value = '$newValue';

  final selectMaglikValue = "-----".obs;
  List<String> selectManglik = ["-----", "Yes", "No"];
  setManglikValue(newValue) => selectMaglikValue.value = "$newValue";

  final selectGender = "-----".obs;
  List<String> gender = ["-----", "Male", "Female"];
  setSelectGender(newValue) => selectGender.value = '$newValue';

  final selectMaritStatus = "-----".obs;
  List<String> maritStatus = [
    "-----",
    "Single",
    "Divorced",
    "Separated",
    "Wedowed",
  ];
  setMaritalStatus(newValue) => selectMaritStatus.value = "$newValue";

  TextEditingController namecontroller = TextEditingController();
  TextEditingController datecontroller = TextEditingController();
  TextEditingController heightcontroller = TextEditingController();
  TextEditingController weightcontroller = TextEditingController();
  TextEditingController educationcontroller = TextEditingController();
  TextEditingController occupationcontroller = TextEditingController();
  TextEditingController incomecontroller = TextEditingController();
  TextEditingController selfgotrcontroller = TextEditingController();
  TextEditingController metarnalgotrcontroller = TextEditingController();
  TextEditingController aboutcontroller = TextEditingController();
  TextEditingController addresscontroller = TextEditingController();
  TextEditingController fathernamecontroller = TextEditingController();
  TextEditingController fatheroccucontroller = TextEditingController();
  TextEditingController mothernamecontroller = TextEditingController();
  TextEditingController motheroccucontroller = TextEditingController();
  TextEditingController brothercontroller = TextEditingController();
  TextEditingController sistercontroller = TextEditingController();
  TextEditingController contactnocontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController secaddresscontroller = TextEditingController();

  Future<void> createNewProfile(dio.FormData doc) async {
    return _profileDataSource.createProfile(doc, _userRepository.token.value);
  }

  Future<void> updateProfile(dio.FormData doc) async {
    return _profileDataSource.updateProfile(
      profileId.value,
      doc,
      _userRepository.token.value,
    );
  }

  clearControllers() {
    namecontroller.text = "";
    datecontroller.text = "";
    heightcontroller.text = "";
    weightcontroller.text = "";
    educationcontroller.text = "";
    occupationcontroller.text = "";
    incomecontroller.text = "";
    selfgotrcontroller.text = "";
    metarnalgotrcontroller.text = "";
    aboutcontroller.text = "";
    addresscontroller.text = "";
    fathernamecontroller.text = "";
    fatheroccucontroller.text = "";
    mothernamecontroller.text = "";
    motheroccucontroller.text = "";
    brothercontroller.text = "";
    sistercontroller.text = "";
    contactnocontroller.text = "";
    emailcontroller.text = "";
    secaddresscontroller.text = "";
    // selectValue.value =;
    selectImage = null;
    isImageSelected.value = false;
    selectMaglikValue.value = "-----";
    selectGender.value = "-----";
    selectMaritStatus.value = "-----";
    imageUrl.value = "";
  }

  setControllers(ProfileModel profile) {
    namecontroller.text = profile.fullName;
    datecontroller.text = profile.dateOfBirth.toString().split(" ")[0];
    heightcontroller.text = profile.height;
    weightcontroller.text = profile.weight;
    educationcontroller.text = profile.education;
    occupationcontroller.text = profile.occupation;
    incomecontroller.text = profile.income;
    selfgotrcontroller.text = profile.selfGotra;
    metarnalgotrcontroller.text = profile.maternalGotra;
    aboutcontroller.text = profile.aboutYourself;
    addresscontroller.text = profile.city;
    fathernamecontroller.text = profile.father;
    fatheroccucontroller.text = profile.fatherOccupation;
    mothernamecontroller.text = profile.mother;
    motheroccucontroller.text = profile.motherOccupation;
    brothercontroller.text = '${profile.brother}';
    sistercontroller.text = profile.sister;
    contactnocontroller.text = profile.contactNo;
    emailcontroller.text = profile.email;
    secaddresscontroller.text = profile.address;
    // selectValue.value =profile.;
    selectMaglikValue.value = profile.manglik ? "Yes" : "No";
    selectGender.value = profile.selectGender;
    selectMaritStatus.value = profile.maritalStatus;
    imageUrl.value = profile.profileImagePath;
    profileId.value = profile.id;
  }

  Future<void> pickimage() async {
    final image = await pickimagePath();
    if (image != null) {
      selectImage = File(image);
      isImageSelected.value = true;
    } else {
      isImageSelected.value = selectImage != null ? true : false;
    }
  }

  void selectDate(BuildContext context) async {
    final date = await yselectDate(context);
    if (date != null) datecontroller.text = date;
  }

  Future<bool> uploadProfile(bool isFromEditProfile) async {
    try {
      isLoading.value = false;
      // validate data
      if (!formSumbitKey.currentState!.validate()) {
        return false;
      }

      if (selectValue.value == "-----") {
        Utils.toastmessge(
          'Please Select Who do you want to create account for',
        );
        return false;
      }

      if (selectGender.value == "-----") {
        Utils.toastmessge("Please Select Gender");
        return false;
      }

      if (selectMaritStatus.value == "-----") {
        Utils.toastmessge("Please Select Marital Status");
        return false;
      }

      if (selectMaglikValue.value == "-----") {
        Utils.toastmessge("Please Select Are You Manglik");
        return false;
      }

      if (contactnocontroller.text.trim().length < 10) {
        Utils.toastmessge("Please add a valid contact no.");
        return false;
      }

      // call functions
      if (isFromEditProfile) {
        isLoading.value = true;
        await _updateProfile();
        isLoading.value = false;
        Utils.successMessage("Your profile has been updated successfully");
        return true;
      } else {
        if (selectImage == null) {
          Utils.toastmessge("Please upload Image");
          return false;
        }
        isLoading.value = true;

        await _createProfile();
        isLoading.value = false;
        Utils.successMessage("Your profile has been created successfully");
        return true;
      }
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
      isLoading.value = false;
      return false;
    }
  }

  Future<void> _updateProfile() async {
    late dio.FormData data;
    if (isImageSelected.value) {
      data = dio.FormData.fromMap({
        'profile_image_path': [
          await dio.MultipartFile.fromFile(
            selectImage!.path,
            filename:
                Random().nextInt(9999999).toString() +
                selectImage!.path.split("/").last,
          ),
        ],
        'select_gender': selectGender,
        'marital_status': selectMaritStatus,
        'full_name': namecontroller.text.trim(),
        'date_of_birth': datecontroller.text,
        'height': heightcontroller.text.trim(),
        'weight': weightcontroller.text.trim(),
        'education': educationcontroller.text.trim(),
        'occupation': occupationcontroller.text.trim(),
        'income': incomecontroller.text,
        'self_gotra': selfgotrcontroller.text.trim(),
        'maternal_gotra': metarnalgotrcontroller.text.trim(),
        'manglik': selectMaglikValue.value == "Yes" ? "1" : "0",
        'city': addresscontroller.text,
        'father': fathernamecontroller.text.trim(),
        'father_occupation': fatheroccucontroller.text.trim(),
        'mother': mothernamecontroller.text.trim(),
        'mother_occupation': motheroccucontroller.text.trim(),
        'brother': brothercontroller.text.trim(),
        'sister': sistercontroller.text.trim(),
        'contact_no': contactnocontroller.text.trim(),
        'email': emailcontroller.text.trim(),
        'address': secaddresscontroller.text,
        'about_yourself': aboutcontroller.text,
        'isverified': '0',
      });
    } else {
      data = dio.FormData.fromMap({
        'select_gender': selectGender,
        'marital_status': selectMaritStatus,
        'full_name': namecontroller.text.trim(),
        'date_of_birth': datecontroller.text,
        'height': heightcontroller.text.trim(),
        'weight': weightcontroller.text.trim(),
        'education': educationcontroller.text.trim(),
        'occupation': occupationcontroller.text.trim(),
        'income': incomecontroller.text,
        'self_gotra': selfgotrcontroller.text.trim(),
        'maternal_gotra': metarnalgotrcontroller.text.trim(),
        'manglik': selectMaglikValue.value == "Yes" ? "1" : "0",
        'city': addresscontroller.text,
        'father': fathernamecontroller.text.trim(),
        'father_occupation': fatheroccucontroller.text.trim(),
        'mother': mothernamecontroller.text.trim(),
        'mother_occupation': motheroccucontroller.text.trim(),
        'brother': brothercontroller.text.trim(),
        'sister': sistercontroller.text.trim(),
        'contact_no': contactnocontroller.text.trim(),
        'email': emailcontroller.text.trim(),
        'address': secaddresscontroller.text,
        'about_yourself': aboutcontroller.text,
        'isverified': '0',
      });
    }
    await updateProfile(data);
    _userRepository.getUserProfileList();
  }

  Future<void> _createProfile() async {
    var data = dio.FormData.fromMap({
      'profile_image_path': [
        await dio.MultipartFile.fromFile(
          selectImage!.path,
          filename:
              Random().nextInt(9999999).toString() +
              selectImage!.path.split("/").last,
        ),
      ],
      'select_gender': selectGender,
      'marital_status': selectMaritStatus,
      'full_name': namecontroller.text.trim(),
      'date_of_birth': datecontroller.text,
      'height': heightcontroller.text.trim(),
      'weight': weightcontroller.text.trim(),
      'education': educationcontroller.text.trim(),
      'occupation': occupationcontroller.text.trim(),
      'income': incomecontroller.text,
      'self_gotra': selfgotrcontroller.text.trim(),
      'maternal_gotra': metarnalgotrcontroller.text.trim(),
      'manglik': selectMaglikValue.value == "Yes" ? "1" : "0",
      'city': addresscontroller.text,
      'father': fathernamecontroller.text.trim(),
      'father_occupation': fatheroccucontroller.text.trim(),
      'mother': mothernamecontroller.text.trim(),
      'mother_occupation': motheroccucontroller.text.trim(),
      'brother': brothercontroller.text.trim(),
      'sister': sistercontroller.text.trim(),
      'contact_no': contactnocontroller.text.trim(),
      'email': emailcontroller.text.trim(),
      'address': secaddresscontroller.text,
      'about_yourself': aboutcontroller.text,
      'isverified': '0',
    });
    await createNewProfile(data);
    _userRepository.getUserProfileList();
  }
}
