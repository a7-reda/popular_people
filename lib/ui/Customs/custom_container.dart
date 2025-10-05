import 'package:flutter/material.dart';
import 'package:popular_people/Resources/constant_of_app.dart';

class PopularContainer extends StatelessWidget {
  final Widget? trailing;
  final void Function() onTap;
  final String title;
  final String subtitle;
  const PopularContainer({super.key, this.trailing, required this.onTap, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      margin: const EdgeInsets.symmetric(vertical: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColor.containerColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        textColor: AppColor.white,
        title: Text(title),
        titleTextStyle: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.bold,
        ),
        subtitle:  Text(subtitle),
        subtitleTextStyle: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w300,
        ),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}
