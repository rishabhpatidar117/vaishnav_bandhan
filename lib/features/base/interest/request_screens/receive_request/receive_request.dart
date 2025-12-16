import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/features/base/interest/controller/interest_controller.dart';
import 'package:vaishnav_bandhan/features/base/interest/request_screens/receive_request/accept.dart';
import 'package:vaishnav_bandhan/features/base/interest/request_screens/receive_request/pending.dart';
import 'package:vaishnav_bandhan/features/base/interest/request_screens/receive_request/rejected.dart';

class ReceiveReq extends StatefulWidget {
  const ReceiveReq({super.key});

  @override
  State<ReceiveReq> createState() => _ReceiveReqState();
}

class _ReceiveReqState extends State<ReceiveReq> {
  final InterestController _interestController = InterestController.instance;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Flexible(
                      flex: 1,
                      child: InkWell(
                        onTap: () => _interestController.setCurentPage(0),
                        child: Obx(
                          () => Container(
                            height: 30,
                            width: 115,
                            decoration: BoxDecoration(
                              color: _interestController.currentPage.value == 0
                                  ? Colors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: AppColors.bgColor),
                            ),
                            child: Center(
                              child: Text(
                                'Accepted',
                                style: TextStyle(
                                  color:
                                      _interestController.currentPage.value == 0
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const GapWidget(),
                    Flexible(
                      flex: 1,
                      child: InkWell(
                        onTap: () => _interestController.setCurentPage(1),
                        child: Obx(
                          () => Container(
                            height: 30,
                            width: 115,
                            decoration: BoxDecoration(
                              color: _interestController.currentPage.value == 1
                                  ? Colors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: AppColors.bgColor),
                            ),
                            child: Center(
                              child: Text(
                                'Pending',
                                style: TextStyle(
                                  color:
                                      _interestController.currentPage.value == 1
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const GapWidget(),
                    Flexible(
                      flex: 1,
                      child: InkWell(
                        onTap: () => _interestController.setCurentPage(2),
                        child: Obx(
                          () => Container(
                            height: 30,
                            width: 115,
                            decoration: BoxDecoration(
                              color: _interestController.currentPage.value == 2
                                  ? Colors.red
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: AppColors.bgColor),
                            ),
                            child: Center(
                              child: Text(
                                'Rejected',
                                style: TextStyle(
                                  color:
                                      _interestController.currentPage.value == 2
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const GapWidget(),
              Obx(
                () => Expanded(
                  child: [
                    const Acceptreq(),
                    const PendingReq(),
                    const RejectedReq(users: []),
                  ][_interestController.currentPage.value],
                  //   child: StreamBuilder(
                  //       stream: FirebaseFirestore.instance
                  //           .collection('profiles')
                  //           .where("creatorId", isEqualTo: provider.currentUser)
                  //           .where('isApproved', isEqualTo: true)
                  //           .snapshots(),
                  //       builder: (context, snapshot) {
                  //         if (snapshot.data?.docs != null &&
                  //             snapshot.data?.docs.length != 0) {
                  //           final List<UserModel> users = snapshot.data!.docs
                  //               .map((e) => UserModel.fromFireStore(e.data()))
                  //               .toList();
                  //           return PageView(
                  //             onPageChanged: (value) {
                  //               setState(() {
                  //                 _currentIndex = value;
                  //               });
                  //             },
                  //             controller: _pageController,
                  //             children: [
                  //               Acceptreq(users: users),
                  //               PendingReq(users: users),
                  //               RejectedReq(users: users),
                  //             ],
                  //           );
                  //         } else if (snapshot.hasError) {
                  //           return Center(
                  //             child: Text(snapshot.error.toString()),
                  //           );
                  //         } else if (snapshot.data?.docs.length == 0) {
                  //           return Center(
                  //             child: Text("You Dont Have any pending request"),
                  //           );
                  //         } else {
                  //           return Center(
                  //             child: CircularProgressIndicator(),
                  //           );
                  //         }
                  //       }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
