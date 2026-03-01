import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/material.dart';

class AwIconButton extends StatefulWidget {
  final double radius;
  final IconData icon;
  final Function onPressed;

  AwIconButton(
      {required this.radius,
      required this.icon,
      required this.onPressed,
      Key? key})
      : super(key: key);

  @override
  _WidgetState createState() => _WidgetState();
}

class _WidgetState extends State<AwIconButton> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
        // Use the FaIcon Widget + FontAwesomeIcons class for the IconData
        icon: FaIcon(widget.icon, color: Colors.white),
        onPressed: () {
          widget.onPressed();
        });
  }
}
