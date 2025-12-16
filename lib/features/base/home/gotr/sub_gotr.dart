import 'package:vaishnav_bandhan/core/common/models/gotra/gotra_model.dart';
import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../../../core/ads/ad_helper.dart';
import '../../../../core/utils/colors.dart';

class SubGotr extends StatelessWidget {
  final List<GotraModel> gotr;
  final String type;

  const SubGotr({super.key, required this.gotr, required this.type});

  @override
  Widget build(BuildContext context) {
    final List<GotraModel> newList = gotr
        .where((ele) => ele.gotraType == type)
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bgColor,
        title: const Text('Gotr List'),
      ),
      body: ListView.separated(
        itemCount: newList.length,
        cacheExtent: 9999,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Scrollbar(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  index == 0
                      ? ListTile(
                          leading: Image.asset(
                            'assets/images/om2.png',
                            width: 40,
                            height: 40,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          tileColor: AppColors.bgColor,
                          title: Text(
                            "${newList[index].gotraType}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      : const SizedBox(),
                  const GapWidget(),
                  gotrContainer(newList[index], index + 1),
                ],
              ),
            ),
          );
        },
        separatorBuilder: (_, divide) =>
            (divide % 4 == 0) ? const SubGotrPageAd() : const SizedBox(),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     showDialogBox();
      //   },
      //   child: Icon(Icons.add),
      // ),
    );
  }

  gotrContainer<Widget>(GotraModel newListItem, int index) {
    return Container(
      // margin: EdgeInsets.only(top: 12),
      width: double.infinity,
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(color: Colors.grey, offset: Offset(0, 5), blurRadius: 12.0),
        ],
        borderRadius: BorderRadius.all(Radius.circular(15)),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Table(
              columnWidths: const {
                0: FlexColumnWidth(4.5),
                1: FlexColumnWidth(6.5),
              },
              children: [
                TableRow(
                  children: [
                    TableCell(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "$index.",
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Text("गोत्र :", style: TextStyle(fontSize: 22)),
                        ],
                      ),
                    ),
                    TableCell(
                      child: Text(
                        "${newListItem.gotraName1}",
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    const TableCell(
                      child: Text(
                        'द्वाराचार्य : ',
                        style: TextStyle(fontSize: 22),
                      ),
                    ),
                    TableCell(
                      child: Text(
                        "${newListItem.gotraName2}",
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    const TableCell(
                      child: Text(
                        'गुरु देव का नाम :',
                        style: TextStyle(fontSize: 22),
                      ),
                    ),
                    TableCell(
                      child: Text(
                        "${newListItem.gotraName3}",
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    const TableCell(
                      child: Text(
                        'ऋषि गोत्र :',
                        style: TextStyle(fontSize: 22),
                      ),
                    ),
                    TableCell(
                      child: Text(
                        "${newListItem.gotraName4}",
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    const TableCell(
                      child: Text(
                        'द्वारा पीठ स्थान :',
                        style: TextStyle(fontSize: 22),
                      ),
                    ),
                    TableCell(
                      child: Text(
                        "${newListItem.gotraName5}",
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//-------------------subgotrPAgeAD-------------------------------------
class SubGotrPageAd extends StatefulWidget {
  const SubGotrPageAd({super.key});

  @override
  State<SubGotrPageAd> createState() => _SubGotrPageAdState();
}

class _SubGotrPageAdState extends State<SubGotrPageAd> {
  NativeAd? _subgotrpagead;

  @override
  void initState() {
    if (!kIsWeb) {
      NativeAd(
        adUnitId: AdHelper.subGotrPageAd,
        request: const AdRequest(),
        listener: NativeAdListener(
          onAdLoaded: (ad) {
            setState(() {
              _subgotrpagead = ad as NativeAd;
            });
          },
          onAdFailedToLoad: (ad, err) {
            print(err);
          },
        ),
        nativeTemplateStyle: NativeTemplateStyle(
          templateType: TemplateType.medium,
        ),
      ).load();
    }
    super.initState();
  }

  @override
  void dispose() {
    _subgotrpagead?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: 0,
        minHeight: 0,
        maxWidth: double.infinity,
        maxHeight: 350,
      ),
      child: _subgotrpagead != null
          ? AdWidget(ad: _subgotrpagead!)
          : const SizedBox(),
    );
  }
}
