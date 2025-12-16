import 'package:image_picker/image_picker.dart';

Future<String?> pickimagePath() async {
  final returnimage =
      await ImagePicker().pickImage(source: ImageSource.gallery);
  return returnimage?.path;
}
