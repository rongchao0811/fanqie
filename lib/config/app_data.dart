import 'package:flutter/material.dart';

List<Map<String, dynamic>> DropdownData = [
  {"talkTypeCode": "WECHAT", "talkTypeName": "微信", "color": Colors.green},
  {"talkTypeCode": "QQ", "talkTypeName": "QQ", "color": Colors.blue},
  {"talkTypeCode": "Alipay", "talkTypeName": "支付宝", "color": Colors.blue[700]!},
  {"talkTypeCode": "TIKTOK", "talkTypeName": "抖音", "color": Colors.black},
  {"talkTypeCode": "MOMO", "talkTypeName": "陌陌", "color": Colors.purple},
  {"talkTypeCode": "K_WAI", "talkTypeName": "快手", "color": Colors.orange},
  {
    "talkTypeCode": "DING_DING",
    "talkTypeName": "钉钉",
    "color": Colors.blue[300]!
  },
  {"talkTypeCode": "LARK", "talkTypeName": "飞书", "color": Colors.teal}
];

Map<String, dynamic> getDropdownInfo(String talkTypeCode) {
  Map<String, dynamic> result = {"name": "N/A", "color": Colors.grey};
  for (var element in DropdownData) {
    if (element["talkTypeCode"] == talkTypeCode) {
      result = {"name": element["talkTypeName"], "color": element["color"]};
      break;
    }
  }
  return result;
}

String getDropdownName(String talkTypeCode) {
  String name = "";
  DropdownData.forEach((element) {
    if (element["talkTypeCode"] == talkTypeCode) name = element["talkTypeName"];
  });
  return name;
}

List<DropdownMenuItem<String>> generateDropdownData() {
  List<DropdownMenuItem<String>> data = [];
  for (int i = 0; i < DropdownData.length; i++) {
    Map obj = DropdownData[i];
    data.add(DropdownMenuItem<String>(
      value: obj["talkTypeCode"],
      child: Text(obj["talkTypeName"]),
    ));
  }
  return data;
}

List<Map> generateNextDate(int a, int b) {
  List<Map> data = [];
  for (int i = a; i < b; i++) {
    data.add({"value": i - a, "title": "$i天后"});
  }
  return data;
}
