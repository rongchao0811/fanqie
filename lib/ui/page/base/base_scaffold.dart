import 'package:flutter/material.dart';

class BaseScaffold extends StatelessWidget {
  final String title;
  final Color appBarColor;
  final List<Widget> children;
  final Function? onTap;

  const BaseScaffold(
      {required this.title,
      required this.children,
      required this.appBarColor,
      this.onTap,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color textColor = appBarColor.value == Colors.transparent.value
        ? Colors.black
        : Colors.white;

    return Scaffold(
        appBar: AppBar(
            title: Text(
              title,
              style: TextStyle(color: textColor, fontSize: 17),
            ),
            elevation: 0,
            backgroundColor: appBarColor),
        body: GestureDetector(
            onTap: () {
              if (onTap != null) onTap!();
            },
            child: Container(
              width: double.infinity,
              height: double.infinity,
              padding: const EdgeInsets.only(
                  left: 24, right: 24, top: 10, bottom: 15),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: children,
                ),
              ),
            )));
  }
}
