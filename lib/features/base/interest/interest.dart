// ignore_for_file: prefer_const_literals_to_create_immutables

import 'package:vaishnav_bandhan/core/common/widgets/loader.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/features/base/interest/controller/interest_controller.dart';
import 'package:vaishnav_bandhan/features/base/interest/request_screens/receive_request/receive_request.dart';
import 'package:vaishnav_bandhan/features/base/interest/request_screens/send_request/send_request.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InterestsPage extends StatefulWidget {
  const InterestsPage({super.key});

  @override
  State<InterestsPage> createState() => _InterestsPageState();
}

class _InterestsPageState extends State<InterestsPage>
    with SingleTickerProviderStateMixin {
  final InterestController _interestController = InterestController.instance;

  // final TabController _tabController = TabController(length: 4, vsync: this);

  @override
  void initState() {
    super.initState();
    _interestController.tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: 1,
    );
    _interestController.startListen();
  }

  @override
  void dispose() {
    super.dispose();
    _interestController.tabController.dispose();
    _interestController.stopListen();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Interests'),
        centerTitle: true,
        backgroundColor: AppColors.bgColor,
        actions: [
          Obx(
            () => RefreshLoader(
              loading: _interestController.isLoading.value,
              onTap: () => _interestController.fetchRequests(),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          TabBar(
            labelColor: Colors.black,
            indicatorColor: Colors.red,
            isScrollable: true,
            controller: _interestController.tabController,
            tabs: const [
              Tab(text: ' Sended Request  '),
              Tab(text: 'Received Request'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _interestController.tabController,
              // controller: _tabController,
              children: [const SendReq(), const ReceiveReq()],
            ),
          ),
        ],
      ),
    );
  }
}
