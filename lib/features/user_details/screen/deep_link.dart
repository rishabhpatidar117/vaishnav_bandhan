import 'package:get/get.dart';
import 'package:vaishnav_bandhan/core/api/api.dart';
import 'package:vaishnav_bandhan/core/api/urls.dart';
import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/common/widgets/loader.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/routes/my_app_route.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:vaishnav_bandhan/features/user_details/widget/profile_data_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';

import '../../../core/common/widgets/profile_item/send_request_button.dart';

class DeepLinkPage extends StatefulWidget {
  final String? userId;
  const DeepLinkPage({super.key, required this.userId});

  @override
  State<DeepLinkPage> createState() => _DeepLinkPageState();
}

class _DeepLinkPageState extends State<DeepLinkPage> {
  SingleProfileController? controller;
  final DeepLinkPageController _con = Get.put(DeepLinkPageController());
  late Future<ProfileModel> _future;
  @override
  void initState() {
    _future = _con.getProfile(widget.userId!);
    // _con.getProfile(widget.userId!)
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.go(AppRoute.home);
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text('More Info', style: TextStyle(color: AppColors.white)),
        actions: [
          Obx(
            () => _con.isLoaded.value && controller != null
                ? SendRequestButton(controller: controller!)
                : const SizedBox(),
          ),
        ],
        backgroundColor: AppColors.bgColor,
      ),
      body: widget.userId == null
          ? const Center(child: Text("Unknown Error. Please Try Again Later."))
          : PopScope(
              canPop: false,
              onPopInvoked: (didpop) {
                context.go(AppRoute.home);
              },
              child: FutureBuilder(
                future: _future,
                builder: (context, snapshot) {
                  if (snapshot.data != null) {
                    controller = SingleProfileController(snapshot.data!);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      _con.changeIsLoaded(true);
                    });
                    return ProfileDataPart(
                      profile: snapshot.data!,
                      controller: controller!,
                    );
                  } else if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Loader(true);
                  } else if (snapshot.hasError) {
                    return Center(child: Text(snapshot.error.toString()));
                  } else {
                    return const Center(
                      child: Text("Unknown Error. Please Try Again Later."),
                    );
                  }
                },
              ),
            ),
    );
  }
}

class DeepLinkPageController extends GetxController {
  final isLoaded = false.obs;
  final Api _api = Api();
  final UserRepository _userRepository = UserRepository.instance;

  Future<ProfileModel> getProfile(String userId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500), () {});
      final res = await _api.get(
        "${Urls.getSingleProfile}/$userId",
        token: _userRepository.token.value,
      );
      if (res.success) {
        return ProfileModel.fromMap(res.data);
      }
      throw res.message;
    } on ServerException catch (e) {
      throw e.message;
    }
  }

  changeIsLoaded(bool v) {
    isLoaded.value = v;
  }
}
