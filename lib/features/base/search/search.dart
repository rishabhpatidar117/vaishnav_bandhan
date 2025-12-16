import 'package:cached_network_image/cached_network_image.dart';
import 'package:vaishnav_bandhan/core/common/widgets/loader.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:vaishnav_bandhan/features/user_details/screen/more_info.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';

import 'serach_controller.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final YSearchController _controller = YSearchController.instace;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        title: const Text('Search'),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.bgColor,
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
            child: Obx(
              () => LazyLoadScrollView(
                isLoading: _controller.isLoading.value,
                scrollOffset: 200,
                onEndOfPage: () => _controller.fetchMore(),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 0,
                        ),
                        child: Column(children: []),
                      ),
                      InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            isScrollControlled: true,
                            context: context,
                            builder: (context) => Padding(
                              padding: EdgeInsets.only(
                                bottom: MediaQuery.of(
                                  context,
                                ).viewInsets.bottom,
                              ),
                              child: const SearchFilterBottomSheet(),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 40,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.black),
                            ),
                            child: const Row(
                              children: [
                                GapWidget(),
                                Icon(Icons.search),
                                GapWidget(size: -8),
                                Text('Search'),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const GapWidget(),
                      _controller.verifiedProfileList.isEmpty
                          ? const Center(
                              heightFactor: 23,
                              child: Text('No result Found'),
                            )
                          : ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: _controller.verifiedProfileList.length,
                              itemBuilder: (context, index) {
                                return ListTile(
                                  onTap: () {
                                    final roller = SingleProfileController(
                                      _controller.verifiedProfileList[index],
                                    );
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => InfoPage(
                                          controller: roller,
                                          profile: _controller
                                              .verifiedProfileList[index],
                                        ),
                                      ),
                                    );
                                  },
                                  leading: CircleAvatar(
                                    radius: 35,
                                    backgroundImage: CachedNetworkImageProvider(
                                      _controller
                                          .verifiedProfileList[index]
                                          .profileImagePath,
                                    ),
                                  ),
                                  title:
                                      (_controller
                                              .verifiedProfileList[index]
                                              .fullName
                                              .length >=
                                          20)
                                      ? Text(
                                          '${_controller.verifiedProfileList[index].fullName.substring(0, 20)}..',
                                        )
                                      : Text(
                                          _controller
                                              .verifiedProfileList[index]
                                              .fullName,
                                        ),
                                  subtitle: Text(
                                    _controller
                                        .verifiedProfileList[index]
                                        .maritalStatus,
                                  ),
                                  trailing:
                                      (_controller
                                              .verifiedProfileList[index]
                                              .city
                                              .length >=
                                          9)
                                      ? Text(
                                          '${_controller.verifiedProfileList[index].city.substring(0, 9)}..',
                                          style: const TextStyle(fontSize: 12),
                                        )
                                      : Text(
                                          _controller
                                              .verifiedProfileList[index]
                                              .city,
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                );
                              },
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Obx(
            () => (_controller.isLoading.value)
                ? Loader(_controller.isLoading.value)
                : const SizedBox(),
          ),
        ],
      ),
    );
  }
}

class SearchFilterBottomSheet extends StatefulWidget {
  const SearchFilterBottomSheet({super.key});

  @override
  State<SearchFilterBottomSheet> createState() =>
      _SearchFilterBottomSheetState();
}

class _SearchFilterBottomSheetState extends State<SearchFilterBottomSheet> {
  final YSearchController _controller = YSearchController.instace;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Column(
        children: [
          const GapWidget(),
          Container(
            width: 50,
            height: 3,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const GapWidget(size: -6),
          Center(
            child: Text(
              'Filter',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: AppColors.bgColor,
              ),
            ),
          ),
          const GapWidget(size: -6),
          Container(height: 2, color: Colors.grey),
          const GapWidget(),
          Row(
            children: [
              Text(
                'Gender :',
                style: TextStyle(
                  fontSize: 22,
                  color: AppColors.bgColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const GapWidget(size: -6),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 2),
              borderRadius: BorderRadius.circular(14),
            ),
            width: 370,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButtonHideUnderline(
                child: Obx(
                  () => DropdownButton(
                    hint: const Text('Select'),
                    items: _controller.gender
                        .map(
                          (String gender) => DropdownMenuItem(
                            value: gender,
                            child: Text(gender),
                          ),
                        )
                        .toList(),
                    value: _controller.selectGender.value,
                    onChanged: (newValue) {
                      _controller.selectGender.value = "$newValue";
                    },
                  ),
                ),
              ),
            ),
          ),
          const GapWidget(size: -4),
          Row(
            children: [
              Text(
                'Marital Status :',
                style: TextStyle(
                  fontSize: 22,
                  color: AppColors.bgColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const GapWidget(size: -6),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 2),
              borderRadius: BorderRadius.circular(14),
            ),
            width: 370,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButtonHideUnderline(
                child: Obx(
                  () => DropdownButton(
                    hint: const Text('Select'),
                    items: _controller.maritStatus
                        .map(
                          (String maritStatus) => DropdownMenuItem(
                            value: maritStatus,
                            child: Text(maritStatus),
                          ),
                        )
                        .toList(),
                    value: _controller.selectMaritStatus.value,
                    onChanged: (newValue) {
                      _controller.selectMaritStatus.value = '$newValue';
                    },
                  ),
                ),
              ),
            ),
          ),
          const GapWidget(size: -4),
          Row(
            children: [
              Text(
                'City :',
                style: TextStyle(
                  fontSize: 22,
                  color: AppColors.bgColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const GapWidget(size: -6),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 2),
              borderRadius: BorderRadius.circular(14),
            ),
            width: 370,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: TextFormField(
                controller: _controller.locationController,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  labelText: 'City',
                ),
              ),
            ),
          ),
          const GapWidget(size: 10),
          SizedBox(
            height: 50,
            width: MediaQuery.of(context).size.width,
            child: TextButton.icon(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(AppColors.bgColor),
              ),
              onPressed: () {
                if (_controller.locationController.text.isEmpty) {
                  Utils.toastmessge("Please enter the location");
                  return;
                }
                _controller.search();
                Navigator.pop(context);
              },
              icon: const Icon(Icons.search, color: Colors.white),
              label: const Text(
                'Search',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
