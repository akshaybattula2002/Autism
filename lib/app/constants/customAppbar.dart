import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showDrawerIcon; // New parameter

  const CustomAppBar({
    super.key,
    required this.title,
    this.showDrawerIcon = true, // default true
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.normal,
        ),
      ),
      leading: showDrawerIcon
          ? IconButton(
        icon: SvgPicture.asset(
          'assets/images/menu_icon.svg',
          // color: Colors.black,
          colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
        ),
        onPressed: () {
          Scaffold.of(context).openDrawer();
        },
      )
          : null, // if false, no leading icon
      actions: [
        Image.asset(
          'assets/images/newApplogo.png', // fixed asset
          // height: 28,
          // width: 28,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
