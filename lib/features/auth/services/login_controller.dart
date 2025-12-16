import 'dart:async';

import 'package:get/get.dart';
import 'package:vaishnav_bandhan/core/api/api.dart';
import 'package:vaishnav_bandhan/core/api/api_response.dart';
import 'package:vaishnav_bandhan/core/api/urls.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';

class LoginController extends GetxController {
  final Api _api = Api();
  final isLoading = false.obs;
  final isSendedOTP = false.obs;
  final isSendable = false.obs;
  final isOTPVerified = false.obs;
  Timer? _timer;
  final buttonTxt = "Send OTP".obs;

  @override
  onClose() {
    _clearData();
    _timer?.cancel();
    super.onClose();
  }

  listenToPhone(String v) {
    if (v.trim().length == 10) {
      isSendable.value = true;
    } else {
      isSendable.value = false;
    }
  }

  Future<String?> sendOTP(String phone) async {
    try {
      if (isLoading.value) return null;
      isLoading.value = true;
      isSendedOTP.value = false;
      final response = await _api.post(
        Urls.sendOTP,
        data: {"phone": phone.trim()},
      );

      Utils.successMessage(response.message);
      if (response.success) {
        isSendedOTP.value = true;
        isLoading.value = false;
        _startTime();
        return phone.trim();
      }
    } on ServerException catch (e) {
      isLoading.value = false;
      isSendedOTP.value = false;
      Utils.toastmessge(e.message);
      print(e.message);
    } finally {
      isLoading.value = false;
    }
    return null;
  }

  final timerTime = 120;
  void _startTime() {
    int currentTIme = timerTime;

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (currentTIme <= 0) {
        buttonTxt.value = "Resend OTP";
        t.cancel();
        return;
      }
      currentTIme--;
      final d = Duration(seconds: currentTIme.abs());
      int minutes = d.inMinutes.remainder(60);
      int seconds = d.inSeconds.remainder(60);

      String minutesStr = minutes.toString().padLeft(2, '0');
      String secondsStr = seconds.toString().padLeft(2, '0');

      buttonTxt.value = "$minutesStr:$secondsStr";
    });
  }

  void _clearData() {
    buttonTxt.value = "Send OTP";
    isSendable.value = false;
    isSendedOTP.value = false;
    isOTPVerified.value = false;
    isLoading.value = false;
    _timer?.cancel();
  }

  Future<ApiResponse> verifyOTP(String phone, String otp) async {
    final res = _api.post(Urls.verifyOTP, data: {"phone": phone, "otp": otp});
    return res;
  }
}
