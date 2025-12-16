import 'dart:io';

import 'package:age_calculator/age_calculator.dart';
import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class Utils {
  static void toastmessge(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.redAccent,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  static void successMessage(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.green,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  static String formateDate(DateTime date) {
    try {
      DateFormat format = DateFormat("dd/MM/yyyy");
      return format.format(date);
    } catch (e) {
      print(e);
      return date.toLocal().toString();
    }
  }

  static Future<void> shareProfile(ProfileModel? user, String age1) async {
    try {
      final age = ageString(age1);
      String imagePath = '${user?.profileImagePath}';
      final uri = Uri.parse(imagePath);
      final res = await http.get(uri);
      final bytes = res.bodyBytes;

      final temp = await getTemporaryDirectory();
      final path = '${temp.path}/image.jpg';
      File(path).writeAsBytesSync(bytes);

      XFile xfile = XFile(path);
      String name = "Name: ${user?.fullName}";

      String occu = "Occupation: ${user?.occupation}";
      String add = "City: ${user?.city}";

      String message =
          '$name\nAge: $age\n$occu\n$add\n see more :- https://vaishnavbandhan.in/bandhan/${user?.id}';
      await Share.shareXFiles([xfile], subject: 'Share Profile', text: message);
    } catch (e) {
      print(e.toString());
    }
  }

  static String calculateAge(DateTime dob) {
    final age = AgeCalculator.age(dob);
    if (age.years != 0) {
      return "${age.years} years";
    }
    if (age.months != 0) {
      return "${age.months} months";
    }
    if (age.days != 0) {
      return "${age.days} days";
    }
    return "unknown";
  }

  static String ageString(String value) {
    try {
      final age = int.tryParse(value);
      if (age == null) {
        return value;
      }
      return "$age years";
    } catch (e) {
      return value;
    }
  }
}
