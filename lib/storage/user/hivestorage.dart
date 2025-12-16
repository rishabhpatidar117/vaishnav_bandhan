import 'package:hive/hive.dart';

part 'hivestorage.g.dart';

@HiveType(typeId: 0)
class UserStoredModel extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String mobile;

  @HiveField(2)
  String password;

  UserStoredModel({
    required this.name,
    required this.mobile,
    required this.password,
  });
}
