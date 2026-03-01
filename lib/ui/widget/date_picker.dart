import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DatePicker extends StatefulWidget {
  final Function onChanged;
  const DatePicker({
    required this.onChanged,
    Key? key,
  }) : super(key: key);

  @override
  DatePickerState createState() => DatePickerState();
}

class DatePickerState extends State<DatePicker> {
  String? _date = "请选择时间";

  @override
  void initState() {
    super.initState();
    setState(() {
      DateTime now = DateTime.now();
      //_date = DateFormat('yyyy MMMM dd').format(now);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$_date',
            style: const TextStyle(fontSize: 16),
          ),
          const Icon(Icons.arrow_forward),
        ],
      ),
      onPressed: () async {
        DateTime? result = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2023),
            lastDate: DateTime(2035));

        setState(() {
          _date = DateFormat('yyyy MMMM dd').format(result!);
          widget.onChanged('${result?.millisecondsSinceEpoch}');
        });
      },
    );
  }
}
