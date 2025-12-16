import 'package:vaishnav_bandhan/core/common/models/user/request_model/request_model.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/public/repository/public_repository.dart';
import 'package:flutter/material.dart';

import 'dart:async';
import 'package:get/get.dart';

class InterestController extends GetxController {
  final PublicRepository _publicRepository;
  InterestController(this._publicRepository);
  static InterestController get instance => Get.isRegistered()
      ? Get.find()
      : Get.put(InterestController(PublicRepositoryImpl()));

  late TabController tabController;

  final UserRepository _userRepository = UserRepository.instance;

  final currentPage = 0.obs;

  final isLoading = false.obs;
  @override
  void onInit() {
    super.onInit();
    fetchAcceptedRequest();
    fetchPendingRequest();
    fetchRejectedRequest();
    fetchSendedRequests();
    // startlisteneres();
  }

  final acceptedRequestList = <RequestModel>[].obs;
  final pendingRequestList = <RequestModel>[].obs;
  final rejectedRequestList = <RequestModel>[].obs;
  final sendedRequestList = <RequestModel>[].obs;
  setCurentPage(int i) => currentPage.value = i;

  //===============================================
  //===============================================
  fetchAcceptedRequest() async {
    try {
      final response = await _publicRepository.showAcceptedRequests(
        _userRepository.token.value,
      );
      acceptedRequestList.assignAll(response);
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    }
  }

  //===============================================
  //===============================================
  fetchRejectedRequest() async {
    try {
      final response = await _publicRepository.showRejectedRequests(
        _userRepository.token.value,
      );
      rejectedRequestList.assignAll(response);
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    }
  }

  //===============================================
  //===============================================
  fetchPendingRequest() async {
    try {
      final response = await _publicRepository.showPendingRequests(
        _userRepository.token.value,
      );
      pendingRequestList.assignAll(response);
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    }
  }

  fetchRequests([bool fetchAll = false]) async {
    try {
      isLoading.value = true;
      switch (currentPage.value) {
        case 0:
          await fetchAcceptedRequest();
          isLoading.value = false;
          fetchPendingRequest();
          fetchRejectedRequest();
          break;
        case 1:
          await fetchPendingRequest();
          isLoading.value = false;
          fetchAcceptedRequest();
          fetchRejectedRequest();
          break;
        case 2:
          await fetchRejectedRequest();
          isLoading.value = false;
          fetchPendingRequest();
          fetchAcceptedRequest();
          break;
      }
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    } finally {
      isLoading.value = false;
    }
  }

  fetchSendedRequests() async {
    try {
      isLoading.value = true;
      final response = await _publicRepository.showSendedRequests(
        _userRepository.token.value,
      );
      sendedRequestList.assignAll(response);
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    } finally {
      isLoading.value = false;
    }
  }

  //===============================================
  //===============================================
  Future<bool> acceptRequest(int id) async {
    try {
      isLoading.value = true;
      final response = await _publicRepository.acceptRequest(
        _userRepository.token.value,
        id,
      );
      isLoading.value = false;
      fetchRequests();
      return response;
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  //===============================================
  //===============================================
  Future<bool> rejectRequest(int id) async {
    try {
      isLoading.value = true;
      final response = await _publicRepository.rejectRequest(
        _userRepository.token.value,
        id,
      );
      isLoading.value = false;
      fetchRequests();
      return response;
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  void startlisteneres() async {
    do {
      Future.delayed(
        const Duration(seconds: 12),
        () async =>
            tabController.index == 0 ? await fetchSendedRequests() : null,
      );
    } while (true);
  }

  ////////////////////////////////////////
  ////////////////////////////////////////
  ////////////////////////////////////////
  ////////////////////////////////////////
  ////////////////////////////////////////
  ////////////////////////////////////////
  bool _isRunning = false;
  Timer? _timer;

  // The function to run periodically
  Future<void> _runFunction() async {
    tabController.index == 0 ? await fetchSendedRequests() : null;
    // Add your function logic here
  }

  // Function to start the loop
  void startListen() {
    if (_isRunning) return; // Prevent multiple timers

    _isRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      if (!_isRunning) {
        timer.cancel();
      } else {
        await _runFunction();
      }
    });
  }

  // Function to stop the loop
  void stopListen() {
    _isRunning = false;
    _timer?.cancel();
  }

  // Function to update the boolean and restart the function if needed
  void updateListen(bool value) {
    if (value) {
      startListen();
    } else {
      stopListen();
    }
  }
}
