import 'package:flutter/material.dart';
import 'package:zerker/zerker.dart';

class FormRow extends StatefulWidget {
  final String title;
  final Widget child;

  const FormRow({
    required this.title,
    required this.child,
    Key? key,
  }) : super(key: key);

  @override
  FormRowState createState() => FormRowState();
}

class FormRowState extends State<FormRow> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Text(
          widget.title,
          style: const TextStyle(fontSize: 16),
        ),
        Container(height: 10, color: Colors.transparent),
        widget.child,
        Container(height: 20, color: Colors.transparent),
      ],
    );
  }
}
