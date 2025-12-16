import 'package:get/get.dart';
import 'package:hive/hive.dart';

const String userBox = "userBox";

class StorageRepository extends GetxController {
  static StorageRepository get instance =>
      Get.isRegistered() ? Get.find() : Get.put(StorageRepository());

  Future<void> storeToken(String token) async {
    await Hive.box(userBox).put("token", token);
  }

  Future<String?> readToken() async {
    final token = await Hive.box(userBox).get("token");
    print(token);
    return token;
  }

  Future<String> readUser() async {
    final user = await Hive.box(userBox).get("user");
    print("user retrieved");
    print(user);
    return user;
  }

  Future<void> storeUser(String user) async {
    print("user stored");
    print(user);
    return await Hive.box(userBox).put("user", user);
  }

  Future<void> clearData() async {
    Hive.box(userBox).clear();
  }
}
