import 'package:flutter/material.dart';
import 'package:thequestion/utils/colors.dart';
import 'package:thequestion/utils/routes.dart';

class UpperBar extends StatelessWidget implements PreferredSizeWidget {
  UpperBar({@required this.barName});
  final String barName;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: appColor,
      leading: InkWell(
          onTap: () {
            AppRoutes.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          )),
      centerTitle: true,
      title: Text(
        barName,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(60);
}
