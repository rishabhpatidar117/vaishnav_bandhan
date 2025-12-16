import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:flutter/material.dart';

class IconListTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  const IconListTile({
    super.key,
    required this.title,
    required this.onTap,
    required this.icon,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
      child: ListTile(
        // style: ListTileStyle.list,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        selected: true,
        selectedTileColor: AppColors.white,
        // tileColor: Colors.black,
        leading: SizedBox(child: Icon(icon, color: AppColors.black)),
        onTap: onTap,
        title: Text(title, style: TextStyle(color: AppColors.black)),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: AppColors.black,
          size: 16,
        ),
      ),
    );
  }
}

class IconListTileWithImage extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  const IconListTileWithImage({
    super.key,
    required this.title,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
      child: ListTile(
        // style: ListTileStyle.list,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        selected: true,
        selectedTileColor: AppColors.white,
        // tileColor: Colors.black,
        leading: Image.asset(
          "assets/images/whatsapp.png",
          width: 25,
          height: 30,
        ),
        onTap: onTap,
        title: Text(title, style: TextStyle(color: AppColors.black)),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: AppColors.black,
          size: 16,
        ),
      ),
    );
  }
}
