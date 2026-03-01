import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class DateSelectPicker extends StatefulWidget {
  final Function onChanged;
  final List<Map> contentList;
  const DateSelectPicker({
    required this.onChanged,
    required this.contentList,
    Key? key,
  }) : super(key: key);

  @override
  DatePickerState createState() => DatePickerState();
}

class DatePickerState extends State<DateSelectPicker> {
  String _date = "请选择时间";
  int _selectIndex = 0;

  Future<void> show(BuildContext context, List<Map> contentList, int selectItem,
      onSelectedItemChanged(int position),
      {bool looping = true, String title = ''}) async {
    await showModalBottomSheet<int>(
        enableDrag: false,
        isDismissible: false,
        context: context,
        builder: (context) {
          int oldPosition = selectItem;
          int tempPosition = oldPosition;

          return Container(
            height: 250,
            child: Column(
              children: <Widget>[
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      CupertinoButton(
                        child: const Text("取消"),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                      Text(title,
                          style: const TextStyle(
                              fontSize: 18, color: Colors.black87)),
                      CupertinoButton(
                        child: const Text("确定"),
                        onPressed: () {
                          widget.onChanged(tempPosition);
                          setState(() {
                            _date = widget.contentList[tempPosition]["title"];
                          });

                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                ),
                const Divider(
                  height: 0,
                  thickness: 1,
                ),
                Expanded(
                  child: Container(
                    child: CupertinoPicker(
                      itemExtent: 35,
                      magnification: 1.1,
                      looping: looping,
                      scrollController:
                          FixedExtentScrollController(initialItem: selectItem),
                      onSelectedItemChanged: (position) {
                        tempPosition = position;
                        onSelectedItemChanged(position);
                      },
                      children: contentList.map((value) {
                        return Text(value["title"]);
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 10, right: 10),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        shape: BoxShape.rectangle, // 设置形状为圆形
        borderRadius: BorderRadius.circular(10), // 设置圆角属性
      ),
      child: MaterialButton(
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
          await show(context, widget.contentList, _selectIndex, (position) {
            setState(() {
              _selectIndex = position;
              widget.onChanged(position);
            });
          });
        },
      ),
    );
  }
}
