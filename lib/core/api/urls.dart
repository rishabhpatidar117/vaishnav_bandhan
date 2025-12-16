import 'package:dio/dio.dart';

class Urls {
  // static const String baseURL = "http://192.168.29.89:8000/api";
  static const String baseURL = "https://vaishnavbandhan.in/api";

  /// get Users List
  static const String fetchApprovedUserList = "/getapproveduserList";

  // Auth
  static const String sendOTP = "$baseURL/send-otp";
  static const String verifyOTP = "$baseURL/verify-otp";
  static const String getApprovedList = "$baseURL/approved-list";

  // User profile
  static const String updateUserProfile = "$baseURL/profile";
  static const String getUserProfile = "$baseURL/profile";

  // slider url

  static const String sliderUrl = "$baseURL/slider";
  // gotra
  static const String gotraUrl = "$baseURL/gotra2";
  static const String gotraContent = "$baseURL/gotra/content";

  ///Profile Urls
  static const String createProfile = "$baseURL/users/profiles";
  static const String updateProfile = "$baseURL/users/profiles";
  static const String deleteProfile = "$baseURL/users/profiles";
  static const String getAllProfiles = "$baseURL/users/approvedprofiles";

  static const String getSingleProfile = "$baseURL/users/single-profile";


  /// Like Profile
  static const String likedProfileList = "$baseURL/profile/liked";
  static const String likeAProfile = "$baseURL/profile/like";
  static const String findAProfileLikedOrNot = "$baseURL/profile/Checkliked";

  /// Request Profile
  static const String sendRequest = "$baseURL/profile/sendrequest";
  static const String showPendingRequests =
      "$baseURL/profile/showallpendingrequest";
  static const String showAcceptedRequests =
      "$baseURL/profile/showallacceptedrequest";
  static const String showRejectedRequests =
      "$baseURL/profile/showallrejectrequest";
  static const String showallsendedrequest =
      "$baseURL/profile/showallsendedrequest";

  static const String getUserCreatedProfileList =
      "$baseURL/users/specificprofiles";

  /// Accept and rejectedRequestList
  static const String acceptRequest = "$baseURL/profile/acceptrequest";
  static const String rejectRequest = "$baseURL/profile/rejectrequest";
  static const String getRequestsCount = "$baseURL/profile/count-request";
  static const String getSocailLink = "$baseURL/socail-links";

  ///```
}

extension OPtions on String {
  Options generateOption([String method = "GET"]) => Options(
    method: method,
    headers: {
      'User-Agent': 'Mozilla/5.0',
      "Accept": "application/json",
      if (this != "") 'Authorization': "Bearer $this",
    },
  );
}
