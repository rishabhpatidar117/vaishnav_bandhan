import 'package:vaishnav_bandhan/core/common/models/gotra/gotr_desc.dart';
import 'package:vaishnav_bandhan/core/common/models/gotra/gotra_model.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/core/utils/routes/my_app_route.dart';
import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';

class GotrPage extends StatefulWidget {
  const GotrPage({super.key});
  static const routeName = '/home/gotrPage';

  @override
  State<GotrPage> createState() => _GotrPageState();
}

class _GotrPageState extends State<GotrPage> {
  final UserRepository _userRepository = UserRepository.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bgColor,
        title: const Text('Gotr List'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              FutureBuilder<List<GotraModel>>(
                future: getGotra(token: _userRepository.token.value),
                builder: (context, snapshot) {
                  if (snapshot.hasData || snapshot.data != null) {
                    final updatingList = filterList(snapshot.data);
                    // --insert ramavat

                    final listtype1 = updatingList
                        .where((element) => startsWithA(element, 'रामावत'))
                        .toList();
                    updatingList.removeWhere(
                      (element) => startsWithA(element, 'रामावत'),
                    );
                    updatingList.insert(0, listtype1[0]);
                    // --insert निंबार्क
                    final listtype2 = updatingList
                        .where((element) => startsWithA(element, 'निम्बार्क'))
                        .toList();
                    updatingList.removeWhere(
                      (element) => startsWithA(element, 'निम्बार्क'),
                    );
                    updatingList.insert(1, listtype2[0]);
                    // --insert विष्णु
                    final listtype3 = updatingList
                        .where((element) => startsWithA(element, 'श्री'))
                        .toList();
                    updatingList.removeWhere(
                      (element) => startsWithA(element, 'श्री'),
                    );
                    updatingList.insert(2, listtype3[0]);

                    final singleGotra = updatingList;

                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (context, index) =>
                          const GapWidget(size: -10),
                      itemCount: singleGotra.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            onTap: () {
                              context.go(
                                AppRoute.home_gotrpage_subgotr,
                                extra: {
                                  "1": snapshot.data,
                                  "2": singleGotra[index].gotraType,
                                },
                              );
                            },
                            leading: Image.asset(
                              'assets/images/om2.png',
                              width: 50,
                              height: 50,
                            ),
                            title: Text('${singleGotra[index].gotraType}'),
                          ),
                        );
                      },
                    );
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        '${snapshot.error is ServerException ? (snapshot.error as ServerException).message : snapshot.error}',
                      ),
                    );
                  } else if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else {
                    return const Center(child: Text('No Data Found'));
                  }
                },
              ),
              const GapWidget(),
              const GetDescription(),
              const GapWidget(),
              // GotrPageAD()
            ],
          ),
        ),
      ),
    );
  }

  bool startsWithA(GotraModel item, String name) {
    final newItem = item.gotraType?.replaceAll("", "");

    return newItem?.startsWith(name) ?? false;
  }
}

// =======================================================

//------
//-------------------------Description Ui--------------------------------------------------------------------------
class GetDescription extends StatefulWidget {
  const GetDescription({super.key});

  @override
  State<GetDescription> createState() => _GetDescriptionState();
}

class _GetDescriptionState extends State<GetDescription> {
  final UserRepository _userRepository = UserRepository.instance;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description :',
          style: TextStyle(
            fontSize: 20,
            color: AppColors.bgColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        const GapWidget(size: -10),
        FutureBuilder(
          future: getDesc(token: _userRepository.token.value),
          builder: (context, snapshot) {
            if (snapshot.hasData || snapshot.data != null) {
              print(snapshot.data?.first.details);
              return Column(
                children: snapshot.data == null
                    ? [const SizedBox()]
                    : snapshot.data!
                          .map(
                            (e) => Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.red),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Text(
                                  "${e.details}",
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          )
                          .toList(),
              );
            } else if (snapshot.hasError) {
              return Center(child: Text('${snapshot.error}'));
            } else if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return const Center(child: Text('No Data Found'));
            }
          },
        ),
      ],
    );
  }
}

List<GotraModel> filterList(List<GotraModel>? inputList) {
  Set<String?> uniqueValues = <String>{};
  List<GotraModel> filteredList = [];

  for (GotraModel model in inputList ?? []) {
    if (!uniqueValues.contains(model.gotraType)) {
      // Add the model to the filtered list
      filteredList.add(model);

      // Add the value to the set to mark it as seen
      uniqueValues.add(model.gotraType);
    }
    // If you want to handle duplicate values differently, you can do so here.
  }

  return filteredList;
}
